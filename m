Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901812;
	b=Gqj1mfMpS9mra8ooPme/paTj2B/6w+Igwpu3y016SjW5yX5rAdTE9gQJ7XKXzgX5ka1k
	 mfHiDJ7rZMcmDxm1onxj53EqHiuFXOOC9EL3jmP9xrsMz5b9DkaxvKKCs1Ogt5AO06ixi
	 gqqpuECsF0EtUnt6XpDUzedt+LXYBJszNCrNSiQiAGrkFx1CvdWxqwK2mTUH2yZEHldX3
	 WArNLPY4HpZZOv7nmRJPn2R0g6M2OEM0jxL8xT4FJ9kBKZANy2gmbyvwVLVKZ+KDW69tc
	 MTnKbvZNb9qf10C/IaSuZn1Yco697wMbhVzgMuXPQQwX3xjAWaGNVKFGKVKEh3kdx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=;
	b=P+ftm3fhbjBv6LkOdFx7+8quYr5xGzL2SMDV5NRmLUlLpiVyryC6Bi3Jdq63vA1vL+n1
	 mFtKD6blHNbZuznnSIuEwP2c8NlYQFyYXbf/PomUTFPbOX77Z/y3qc/JQgbm98SJkMygF
	 iFlh7BNxL6OwnybFEz3PV2g2HGfQnkBOVCqIWZV+5qd4hsawS/5DyhJudXyPb5sGlk5Tz
	 9SnY4zqrTULMXhUHks3yMo+fo+J5botTOoefVYpw1wk/ZQasvW2eo58bZnZuKbFBY37Gu
	 q1LOgnHcXRaTFhEeD+eAnw6VknRUPvbDgj4+PvByf5QPv8sh9xGN84jtu4iKqnwmJSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4zUoJlc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PcNugilc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBF8606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBF8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4zUoJlc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PcNugilc
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J1Hj3177846
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:23:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=; b=k4zUoJlc0bGXGOKP
	AIgbQrfO0DO7gCKkXQLoyQbXbJFpWX5QVeWGj8+nbVgfKhv+hJ4auqC1qDvWgLG+
	4eyVs+Jo86KtKdO80Y3S7iDwx/xlyzLSQAvPthAq0fX71FjSx0iDohJis3IT/f2f
	J9+M2sjYTpd9FIL/c62+zXHBFqaY8qqnlIFXZqUkY8nDy/JlX8CSDrc0eVET/nh1
	XDaBPHgTWEuRJj8GrYoJ4EEGhNL3F3lwFVRXYrZEennieo9ut3fAfIZ/1D5haiNY
	ZjuryfwkR1NW3pYrtSIi1q3RmlDuwCImvOhZHmU7sEzo0T5IuAzvrexjiQwDxjbT
	/4qkiA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gvfs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:23:30 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so3994991cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901810; x=1797506610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=;
        b=PcNugilcqA0LaWFghfIDwyZDNUEO5aT2GBnz3qJGmUIVLkqgLDFhsAQgunI403XKW+
         AcBh1TSkpnkv6aQfjHvm2hR7M720c4PFLaszfvFUtVASX28eBQp4Hedhk/ZmFyWtdV5K
         mFkQQQh0UgxJuIlrhRnIZIBgQfzSscC+chEvkPCI+yucUEVZHrT0pbvu1oud9Z7kQHde
         1AAmtm6K+CbsIT+NWn/xLMzg5vRQDDvG4QsIDEUAH3Jh77Tm3XzPShym2CMi9v/+7lXZ
         C+ov4EoC7sm7I5ywiLHOsL6PWVJz1zgkN5qf/ZuDqmWutr56OydBwRAGh5xvp5/Fr8Wp
         cU5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901810; x=1797506610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=;
        b=2uyvbxTiJW2RpFUXSt4Wm26wetv6GjeiNAb7D6lJT+UKzxQc3lvhcT3BNAAF8hwDVG
         J66EVV8pl+CX9/D6b7ODPMwQxs8sDnJZK3VKkCPLklHnSJoRXswx8BmhNEHzj4tuSNTF
         AZ++eDmaA1wipuou0YUjH1xhFJrQrH5Sk3ib5PE8AHJK7lWNHXLe2D71gSyzo+V0sWFu
         NtDbjyWjVbyiEuXK1uroSDlHFjsnqka8kFwN05rX/Tr3zBEcBoZy3qG9st/YVfuoCxrF
         /PDFk5oknxn6utcNKK5rQ0fpE+vFNVX3bacht3jvAgNNbuDnROMbQDB+Gwz32kxe5SUm
         RPYw==
X-Gm-Message-State: APuU4Z/22gUz11nqpTWW1+j2lJ5hQfY2Ja6geSax1UTvKXIAw75bzqSn
	HzeUlTQCHazulJ3FCtzRN2E0dsHIliq0PneLoSzKSvS4rzEKu4mOhuTcdWD10fSeSJQ1KLaQYe4
	iq76jh9+9JIe7gtokUvklaXklGCOz41mk0pQAVQ66/s1dYAJ3e6fcZmm+joyCz1c8Ck7M
X-Gm-Gg: AZFdTZeQGCe2WAJdVqsJOzs+NXHkH0pjWBkOmAZ8EoT1DsXyZ9EbRuSlP9nNW3z2RF1
	x0Xx6smChaQhdhCEAlKYqfkcH/Or3BFkNS4b94ipczRk61+HrqP7QR+iXHEpNmu5tXij8Y7Ti5+
	3v1E1GyzxiSMPiUBMA3WD4TtwKgnKnXBOp/XAyI9NK8zzw92ntnEB2b0iiZxinjZjOg8FbtwXZP
	EalnrXLQRIoOizZi3M/3ieG4zxzUyG3J1DxYeayL2V3HpR+tL5yQcnQTW/NeZRvSX1XeL6n/ES+
	S6and0dW91Pzr6EFnLuTrG3ugl7wE3A+TpI3+e1/g45YsGy6aftXJ8E7tEnj7ir673g1glRqZCi
	ACtbovVyRKbJEucGilCIJ8IBhEfPf7DyeKz8PAPbqxx92ytAMnLZ2xyh5k7cBaSXBky7Iuho=
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62286901cf.5.1796901809760;
        Thu, 10 Dec 2026 03:23:29 -0800 (PST)
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62286611cf.5.1796901809355;
        Thu, 10 Dec 2026 03:23:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d98csm182147466b.72.2026.12.10.03.23.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:23:28 -0800 (PST)
Message-ID: <7978bd88-9288-41d4-b2b0-583f87b1b80e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:26 +0100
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
Subject: Re: [PATCH 3/5] arm64: dts: qcom: Rename HP EliteBook X G2q Glymur
 variant to -oled
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a8bb2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=2H3wbWDeH7hFNdF8U0cA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-GUID: 82Sogb1-3B8NyYshF4YEy3zQeMdoTBpp
X-Proofpoint-ORIG-GUID: 82Sogb1-3B8NyYshF4YEy3zQeMdoTBpp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX5DpdMLAUYF+s
 GS7XIier+muMgjN/HlYw/P7R6CEoHf0BGI7g5BmkSnB/ri6wq50wguFvLmUzQqE+8pKPZkJ1kQ5
 TIErKfLZS11wSRpL6u91V0UHVRgGmg4zUPy5+6ewlKBeyH2k2F9kyFYnYH5hqcjya8HSfylLy6w
 czjoUo9jlMT9Oay75+Mv4Di7tQ5cu9Pl2mg6z+K9rYpL0UQtRu5/EdZjq44hNG1ccK3jNS9ukNM
 Ic5yC62l/jHUT86GlRLWVsmZvciz/g2Lru2ey311X63LkEH2ae0oJtmvv6MvcvAO3hyKx0heak3
 t23DfLZBaHsG9vsWE39v4/qfjEHiM3Lpc35nBZX4AalFiX+kRaiEdDNjq1CXHbzulvhPiGJ2Tjh
 MQ7tt4rD2cq04ODgIHDFb2d4WZgdrAab10jd2ZbnMLtItGnzzyt/SYSK1cWM/qYZLOtGGtmEfxf
 Wk8Sz4hJ9QTYwnKoCsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX8NrmWjw61iSU
 40hM+rLTMAM3yoEewWzmG4uoEqpwYSdjtfErqJRD73JVEx+3Y2dAWZ7rXeYTTNB/q5OuC7FumGc
 wj2b4UztpE63YVK9zhMTkuUdqlXOXhw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

On 11/30/26 7:19 PM, Tobias Heider wrote:
> Update the compatible and model to include panel type and rename the device
> tree to glymur-hp-elitebook-x-g2q-oled.dts to match the panel-specific
> compatible.
> 
> No other functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
