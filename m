Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986692;
	b=qA32Z9GIrD3veH+WF82+BmnbrE69sLp5TVkkyf7Ypv983reLLaWqUHbN+1PCOLnFjZbI
	 gbHhEDfUYgLB0aIjbUb6OWDCtxm9PwgI1cOTksehOY4YTLzt69KmmPsamgCQjLBwI/Jvl
	 XgMSGw81SKeIQm4AVsuAOlTKrTERKTzSHuc6XD1CHCePdA9CL8UUlBC7YxXAv6JORVC5t
	 3qz+n98pEs8mGVHYHLnNuZMR3nzk3zOKdKiG3pyqyX6ppYLqx49YQu0qmD6LzVzs4y9G0
	 p3j982IDPSxcKw/ogm8/G85ELDjca8m7c/YncsrcAepYkvJ4xApSQbCsfD9CcuKvohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
	b=4OGYsxIfXDzIlZMOe0UgoL1UKi4ePsP1VXdqGg8i0WRd97nKo98bFtw5DA/ZL9QROisf
	 5XboH0eLxVpSpG90sRuyhU9KgdhROaS0DvrXqAqAw3wK+a+xz89Q4rF26dF7Y9A0CtKG/
	 vbehqA6zJNRFNHAjWsizA5PlS4chZYLMJiQ9fLitUz0kndP+icDWzJhewfVDR3LGk7sBx
	 CS5zirnSVNxzOICrQYdkqJodnkQtL2I7b5/S4EQdJwyIAWsDPDWr+iEgxN3JQi3xqv2j3
	 cObxjrxxfvk7UnO1n7zeNG9d/bB3KwYkfS6NWywk2xbzVMCoicNtjHQM9MiHIUyelYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kUnXkfqp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kEr6F2k/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2DE606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F2DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kUnXkfqp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEr6F2k/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSW52956576
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=; b=kUnXkfqpdh29MfcT
	POrPfTkyjId9ZuI/B+esKtYgDqG/i6QxnQZ2RRaOOrGVUNdF9EhqQCg2xzJuds8w
	7U82eWZIxlvkZOLuezHrPQxTcx5vEiFfGQy93vivFiGeJ/Cb6i98YZ3AGasUUKoB
	NEKoRjgX5IUEK+69evArwxUTdJy5ElKsy7KDmN4jTJZAk3P8IxPJK8z5TnSl6nDc
	GKT/Jv2KxSRoJPMXxxbET1GcnsOG3XqMkQh7Y5MdltFu3vOtZvl1JFYwKgtbv4pk
	9B77najUZtaMElFp+KVjQ5tXJvUkm/HZXXUjeQ9cNnbHSpB8jYHs+w6g4dEPhMTY
	7EGVqQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2p77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:58:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94965dfec53so17836485a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986690; x=1797591490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
        b=kEr6F2k/OyhE5D5654S/frhHNDkprasd0o+lPkfP3PCJTlBb7M0cIcuU3ME5wu6v55
         AowFGal/HOnU35JbhDD77KNRkk8B29MqD0qbroniR30QjOeznz0hpEVPwj4AzsvHSf5k
         2ScjY1F6v5Z8FxcWc4IeGss4DG4xrL/v+sWB9tKpNkQJONetOvGGF5ymTcN6DrCiY77Y
         soewszW+hhcSJXx8aCAGeRCDLB6DVzSpGLmelZ9cQhlpyCX0rKrLrm+wJzBdoUWlFu/p
         cpNdzDYE36HKlN83GVPnuE9Me1pXQ4yv98EpHriYzC2UxXS4w6vP10AaIc+4KSAgfRmz
         0WSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986690; x=1797591490;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
        b=DPMbuU7AirXfIG8j+jh2J2Pe+EUyzSWHcgtximU83KhPGkSOLrnlg5IWa8zIy7UB8W
         yDkkMbwDVWogRL4tQ/gHqKTFlJ1um+5yC6eG3Zr7inIB2DTbZArFXl5szwMhbJfG8n/E
         2XJoxSwkBULizfCeHCJL0bz82JrFCbOy43ci5ISS76Ih4AATkE3sjppLU42jAGNCWKJC
         wHgR70t5RY409+owtQhgNHrAXgOFhqcMPql6aK0uHQt9MIDKx0keSvhR2ar3Wgbz3FJO
         FFpFHTOQYa9od4nYyxxzubr7td6AO+GuU5dL2XNNL3brKfoOegQ43dRtYYx3El27uzPG
         6jzA==
X-Gm-Message-State: AB4q+uHGfmuyfnmtH9l8zDz87iKO3wHFqHfrsaU/w2vxaLC0MRsg3jkj
	ya5fmC/ib6fBxeyc1GkZ7AM2pnqyOqtN1wOSjOn2Bp1ydFCsAOHkfSUGQFAuGIDtbKvSFtxksOb
	NbgA+h5LjV4NvAvV1vA5QpyM9Vk6JLxXxZ0pQmLEj1Ptgm8UPLk7ysdXVNRlUYNiAmLzA
X-Gm-Gg: AZFdTZeul5Ji+kDVisBf1tXXfucT/+kKFSvd/tUYNhj56gWmSONa4xAyf8yVokXT4ly
	PRMGs9yak08gkCA2KJx2sS4rlMb3zEQf67olxQXGcskcPKNylraRSvV1GTkQFai7raUgW2PJjfU
	W4l//jDroN9zr6PqGvi9V+FwLjALb8abbw3lKU5r2LAfywDeVQLkZaym20grZm56URucLiatAWg
	zC5VO+DprzmL5J3HPvFuFEIpBEXH9MXdu+Ke3O5VNFRZ7Ea2I/PXFScRZiu8hpzYJTNDJDA5BwW
	PB73BrWAIjyQ0XcLL+Uk2NmJMwEdUHO+q0Ra571rpjaqE6+S3Z+PmSfHVvpWaliR0GLNkBPni+W
	2r4fuANJkGZEj/J2uikmYt4qA1+p3uZDXYw/xcKDJEXsQcaH3ZTscJptiwVE9vZe5ondaHm0=
X-Received: by 2002:a05:6214:238a:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-923e56f22demr42303006d6.4.1796986690020;
        Fri, 11 Dec 2026 02:58:10 -0800 (PST)
X-Received: by 2002:a05:6214:238a:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-923e56f22demr42302546d6.4.1796986689343;
        Fri, 11 Dec 2026 02:58:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab10a8sm67506966b.63.2026.12.11.02.58.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:58:08 -0800 (PST)
Message-ID: <b592d187-4495-47d9-aa24-151ff12415de@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:58:06 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 overlapping AOP image region
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-1-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-1-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX1Hee6epkcQFd
 dLXtb171aZb7mpELtVxeFsFHcjV2qp+o2QONpvnw2Y1sXT8Cl5E1MyFb957stCiRScyDgTrvkCH
 9dwbYZNTAEt5Hhq9Edo3TKVz0QJYdAXFIEcSCjArfM/gFupsSa4RgQqgKn8vz8HnG+gLQuGMHXV
 aATTSvZxSHDRnu/UAkItEwlnIOouaipHW5qAbnQBbb4nw8c9ZReC70dU/cNYUpzS+fUUWIxLMvi
 B7xcu8acGY9NBbPmVPpCCEamiffG9UvZ2Re68jRJ1mu92Gq4iBLn19QgBwz4V4rePAplaGtETtd
 mIdg+mmh/KVhc703nXpVU1JgvP7U0kTnsORMKdoTmZOdKbQtFFtqMlM3sEQ7C6VxrcPhqC35X0c
 njdIteJnIsgmM03I6yhtIb+tP34f8QaqAvPQK3Vked58yfENvhbwXqsVGrpXPSnhtFWZNzE5Twe
 Wf+Gye73mMu/sJoKRLA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd742 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xOfRrLWsdAW57gVit7sA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: djCoWE9sQ0NhwBcoZHV6xSnYOY6ag-EC
X-Proofpoint-GUID: djCoWE9sQ0NhwBcoZHV6xSnYOY6ag-EC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX1E6SPWXQlbZO
 ULL4hNurWK2NXeWB9ebsjtxP45JlfXK+eMImCO8eD6vU14d7cG0G9DnXjBpRoU7yUq/xL/0m7q0
 vgXJjCvvLYZQ9beznvPkN2kKIBMO1ks=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The AOP image carveout at 0x81c00000 lies inside the xbl-dt-log-merged
> region (0x81a00000-0x81c60000) that sm8550.dtsi already reserves, and
> the kernel reports "OF: reserved mem: OVERLAP DETECTED!" at every boot.
> Drop the duplicate; the memory stays reserved.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5

This tag is deprecated, checkpatch warns about it

> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
