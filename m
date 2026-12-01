Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136189;
	b=YPSJ3hI9FrKVtMoj0zDFuDnqkZ05CFh3u/tdd3oYgQVz713zBt4erExyrNDODTxcEOKY
	 dTwjBjJpgUTXE/nMDAMWfLQPFBZeviPgOfkUVWTF7vDMg3KLS8vU9otEI8SG8exZYq6Ug
	 1jqm3Ve7njNvJKMwb98gEQB10twyMtu5d0q8N2/8VEkP1E8IUta26Nc88KNUVDIkxi6lX
	 BOhaYRWnBcAn5h9GK0Nrrlfa6C06XmJvJVkuqmrLUviGFXJ0ijVNmghY01supyuByMAEg
	 dgU/C2f/CAXegLhfffXuWDwx7TBZKUb8n/ZtqgNPuMulT44eCIBh9gt+yZdkdsgB2QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=;
	b=PxL4XXkl9TncMbSj1ChdpSiQIl34zOjDyhmjgVDAQEPSTN/RlyQGSxwD0B9SP24QwTu6
	 EAykWZXhjNg2/8Y0IBzB0QhDtyf8ZSsHR9H1IhC8ab2tQ/8uKoC7XLp93M1R+miUelQNA
	 iEpf+YoDLX6XtvE90gUnuDOUu5AYT9UIwcz+o+qHuKKbMohFVI5BqZmQlvUpFp2R+oNan
	 JhnRb022MphMYo1Ak0obsk+z2YHHKni+aQ51yZ/Rqaqu05OdX7/JI6Bp0YW3BGwhJA8F/
	 UIsYuMfKsnJwNvAPccDPxYV3UtsgsPQx5tPVr51v9GNAVRHIFVJlvPjfqc/gF74jcHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gsJJrDT/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GT+LBFyc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D173D606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D173D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gsJJrDT/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GT+LBFyc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1aDK1172502
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:43:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=; b=gsJJrDT/B+FQh1Uv
	XkvYJdl90Ya2ZsIBZ5QFbgtU+OGOB/RicJk7aO8rN8ovoyhyt7outD6LaXvdQqqo
	lrV4gsGFzKYoZQfjFGk9SHXd3DdterLV92aArLKcj2km4BBzQ3r948NgrqhXIuKV
	8h12KVXAaXAhLIUZwyXUBT/dpmcKCbWbcxQ9mrdAlVSnFv2dG5LptdCu2+tEEvfU
	ZIyjUkPplFYOrIBwzP/ixvBQckZKI4Nn8xrRsP3YyicpSJjkKLAtwUuX9Lle7YXg
	zSMojXdFmf+mwtIze8fYWe3CN90g6tsaVXC/c1fNPQjYY4LDPvRK4wUgzcN2HKjt
	ZhE21Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2gne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:43:08 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94993a54a73so111693085a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136187; x=1796740987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=;
        b=GT+LBFycuQcWbIqJpHt8jTwVemkP9JCGCLDmTA7MmGVlINVq4eQPYS5mLzC/V2Iexl
         yHg2k9Xm8xNv82IEmXK/dABIsGVQ/s+b2jaupx5WsKweeEw03sUR7GajsgQ0xP9JNT1O
         0fSxZ+3KxnwlhuBgNQNG/R9srHZVWwmxbVVavDZz40xjMAJRuTFjKFboY1loaBF2UDrU
         IS3UXDD8AFeqSRZMcWU9T+7LBvZG++4bOzCdg171ud+Du6rmo3hN13nENltXhJyoHefK
         idE67ghfRGH73GV49YNTR0+elK9WT9eXkKWs+g52UGgAPP/qls/eSWXqP2lyFXwtk1TP
         xBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136187; x=1796740987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=;
        b=UIVjxakfuWhMwSFUPe0PWsaaNx5gNFuhEsBHgSzDTZh5T1uHCw1KRF2X/pIMyrCEFK
         9/3V1hWq8TpOrKv5qxP8DY7k5yOO/kqe7JLRYyRciidARAZ4DstIJ+2L+rmiPrxOoKCS
         nL4y5tFueBI6pWYy0R/vgkgI7L2gCqaojNybirE8+HxjOUD4IzFzkShD9NqicA7XQDeG
         tdYod5QVcWJZTHRinpGI4U0jVravIaDg9e7jxKekPCn80lYiXr5Jr/pdJGzD8H01dk45
         tuj5QBcH6kWoPOcFrBl6f51vN9jlXVFGM5ISktO+L9dRD5mZt0Q0LyzigrEweka+YEvh
         moMQ==
X-Gm-Message-State: APuU4Z+omX91DFeF+pehcaKV0vaumSIXXv+WoptJUwhzsQGKhrTEN+BQ
	d5GmS3tg4DtaEvtEx6RsWzAtYqdWCnkdApbYdmAFp6VSSd8Wrq0hN42a3oS4KhYfXWHxpU/MgVd
	1BMy/JeX2fkiPcBvBxGL85uUQ/tkgeW6Uy6Rb9MZsHclMB3uYKdk3IK/RZ43qvHkTXds6
X-Gm-Gg: AZFdTZdPmwn+ZOG1R5WMnGUZCuqf6LkoxPUX9mnskeNpSwOd/DVwg4Aq90hzzVdX8ua
	NsOhwGWc5zbI0JUWboSmdLE97Ln8BQn711dWZ58nBSJCSJ8M4zHQ41dfTI62bA4+OcaqUVY2ZSu
	XLfDiOOa6zikyyc9JO434ywoyKgZEUzBWHngbrpJuUBGNHAJhScEpR0jgLbN51AW4HRTvfWKFt3
	7GgRKYvxlNkEWK+Zh+VR3Y3THamStd2JqOBqp8khwvz6aSHQML3WhDDnFR+dD5XEm7CS4Kh6dq1
	wcNR6Yluz4TdDdCOb2CRI6CD+h0ELk7GTApHgUEdkExKd5IkloA/o3Vy6W29bX/K3+iPpgoHad1
	VLihzPr1kyYtHQuF0yoKsSieYVqOhLiXHAgwCACerEFVhQckhxM/6JBmBFRundmJgWUzDrw==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6979843485a.4.1796136186977;
        Tue, 01 Dec 2026 06:43:06 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6979838585a.4.1796136186417;
        Tue, 01 Dec 2026 06:43:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68a9asm1274291366b.30.2026.12.01.06.43.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:05 -0800 (PST)
Message-ID: <3b66cfdb-708d-454e-984a-e8d4b48edf83@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:03 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: x1-hp-omnibook-x14: Add the
 DisplayPort audio links
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-2-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-2-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX09oNsqOc4Vix
 FteZd3H/EDnKFiyxkLDuT3ciKq4aowvzI35LcCMG9nJTJseT2MdyrbZA5YXW4N/npLSSR17Wwes
 hYuSSuzO6AkeZ9fLCOI8vVZ9O7T+XDf+JVTN1uLBb54NKpNzbyoKiONhQ3SPtBVPnPLCZCeiG5A
 SwhIjOYiAzV+W8ogFYvpucPp32I8mxb73Eit888got4cTOnxxDjVkFxKvVCRW4Vwe8/FlbwO+P0
 7SFhCHOjNtMufF94+R5/bT+e8Zus0OUybaBrsaH1PDpNpHAhYT3YcAeDfTCNiZJCs2WfjGQHWpv
 jDNR6P0Lbya+Ejac0FJvIDoTA+9PezmMyAZEVD2vSAqsE4UA7f0KBD/liB+Ly9IgoB4u7bNPG4B
 W37U2z+nz4J+dwOAJiM6pEDkYtBOwW896reHP4m+Svna4CDbrxNlwxpsKPKy2vhmyr8WckW1a+N
 DNZ4qZZ52NtDvDeZFdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX8S6s4u/Qvd/u
 Izhklqwwe9Lh3dIhP42mXK/+jm/67Vadu1Z15SAIB1RhGQ5Q1i7pWEQW1XdujrheYQaqQcpQMTu
 kVcF0Q51lCeUcLmliUCZZ+QzZ8UaUE0=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0edcfc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=mghyjnV4glCbU3Pce7oA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: f29o8tY9slOUUV6ftowtg4igDLghGp9S
X-Proofpoint-GUID: f29o8tY9slOUUV6ftowtg4igDLghGp9S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The OmniBook X 14 enables the DisplayPort controllers behind its two
> USB-C ports, but its sound card has no link to them, so a monitor gets
> no sound. Add a playback link from each controller to the audio DSP,
> as the ThinkPad T14s's tree does. The laptop's topology in
> linux-firmware, X1E80100-HP-OMNIBOOK-X14-tplg.bin, is built from the
> T14s's and has the DisplayPort graphs.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
