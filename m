Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227133;
	b=nqRIZf7yVtPIGU9YCYZyo/wjLCuDu/Ui+6MAHKHt2kU51YMihz9GRsdLx1Kjf8nPT8eQ
	 upXxCpzcpQMqqHpnM6rwtXADWUrfPc/Uf/VignLQBvyrq16J1fGdmv5OabyBSCy3s8ptI
	 Pb/TykPCM+bqetzvqoxhDhVDVOvP2fHEV8UzygOw3W/sTH1yLKQzFMxh4DSmovCgKfYfO
	 Hjh6H3hhH23w8xMulna3/Si9XXzwwLI6vCFs8adLWG9mHD6pB3W4Ox5i6pjpE0TyFcHzn
	 WiVXCnTBqs0Janh/Q60fFuEYUsDt9AW4ZqU6eDNlbTPIbWo9VGr7U/o7scmVwAm0Ayw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
	b=vrHQhnmRbGfDXQgsMjUtOm1SCbBt4T0ofMbsaNdeiK6xVKV5U1+rL1r54rZY1CwbvGFj
	 rP+SPny1t8zM63b9EOxFTB+qnapPsx0olCo/O9n7aypyYFJ17uOJnUkCCuUwWyF+gqlYp
	 Zg4mZF0XEmsk/XoEDFlN23+0xbDVfU/3Y7nsW76ohtsJ222jETMuw5TsqftSPTjPAKFG4
	 HYT5bgGLqXfD0ojySs3gQ0YYDgbdV288yPaapelnj1GjMzfjEZ2Kpb79G19fIfAlaWURO
	 rKGuqGnmE/OtIUukIEyGt0g6PsYm+04KWI8qybgZVAyrzVDTEAdivIPLdxWl8tQ+vyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZulj5d6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HX/qZQlQ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80587606A32A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80587606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZulj5d6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HX/qZQlQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ618038417
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=; b=eZulj5d6sBmw8BhM
	UB3GcEk+MmmV66y/vDg3CI5nz6nc1xg3NTZVa6qH4XjWKm1HGWqACW+oSuFanuJo
	0aE9z0KvirG906CgixxgBHwBGZAqM3wwJuVfanRs25AepPhbwMvyzVUX5ENBZX52
	jdref1la27MnMCYzG9bIPFFhyLJt3qn6bg0TR8W8wTC4PFQ3FEhc7Xrk36SnvFkU
	PU7fzaJVaFmVOSFnt2b3xvmYTef0ZR+6ePQf9tJICFfEE/gsw7JXuW5aexBC46wD
	kWKeb0rSp0YoGwKKiVLO72E79aodz8AFy//BrCkGRLy8EKQB3viBhtY0b+F5rBhY
	fgjQxA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1dsf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:58:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949664eec1fso176487285a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796227131; x=1796831931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
        b=HX/qZQlQbMtC9r5gSetQ60Eblwx0CGZ2vr9vjhTfkRHbMFz1rJJqHZZGlbugRdu0aB
         YuWxWdzrSZVSALBQUpSwFjNQw02ywAkFTn0kYGc3G2plRXYrmGBCPkF64GKYdf+cSVne
         DsmB+adS+0hKNqICFVAikCt9e+ZWo/X6p0FnGCinkdECDs+YdL7R0v6cDgWkQ1+g4X0Z
         qTw7VCrHLThAHeTpvtmu65S4Ta4Lhpt7v4XuyeC1tWceHhaeHUt9WkQgiN+L0mfZAARL
         VX9dpgR82pPbNp02xXiaCffiZPXaIFp85U1klirXEKQzD34SeVNQV4iXNm9dMnEKWk+E
         Ymow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227131; x=1796831931;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
        b=Y3iMOj2zejg7yY8bxGC+AWDo/qdMJTOHYLn28YWWaGcN5HeLJuNrvDoAbE70V5t0d5
         5AtIrjkJvHvolsbZNKswV7Qo7W7G9qcXqlRqeD7OhlWkPMDHgKqtgbNj6omIVyJcNInO
         1CmHBO5fFJ3PSIH3jrtKtSF3aNQaNqwEmeHpjAQzJQQmcliajvaOwpIyS2wNsMP2RRxM
         57XUlR2fE+qbrX3JlGOr1DcXZ87ITWdW05oNXjIBakVzUcYgiXfIe8xjLSbGq3ESebrS
         angM4bu3l9rS6Jkz6l51NI+cPB6KBj2+FIek02yKOFb7kru25sNHRSU7ZZHFa4d3h3pp
         4K0g==
X-Gm-Message-State: APuU4Z/5Bl+TOY1U731iyUYv7aV81WRLAZFbCCNWWd/WUenqtecvyvRM
	OKvOfUtrWB8ojbW1LHnbCrrAFord+vuS/hvdNUaC0XSeU0+7EpOINv81JX/IWO2dksgKrK4N3Y5
	0uO60sPmQpEdws52zCAW85NeKCAbV3gp+rf8gy7x+wbSqqxjjDEgQJsa/DaHmO/mb2nT7
X-Gm-Gg: AZFdTZeWkCf8KhAMTG7rZ+eLyW+WoFLEe5PH3x5coIxNvZF0uX0BJWTi+w0Z91yVHlN
	oxqQi67YMu/SHKddcCURnUzrP1YZrHxxGCMYE3g9sfLRdXmmyjX1W5TdH4ChqrKX0cb55HqUUsC
	Oic3t1BlT+Zk2hR4G1rqJdVwTSq9jZxRD7dxj6QxKmtIxZs8Mf0Ogskbfs62RZWhHn5/DmxeMgN
	QN06M/Ml5HlOqbZErBR1JsffstIf5qrTBHs/VMbZlEv3EuflwXF2HhDuXhUTpmYnrx09e2ASNyW
	jJUdL4XyEZp66z0zhCym6Dl2PU1E+GxUVhutOGg8TaSHM+dcTj9/uNasQiZb1Hrz2udePfKn5MZ
	jJdY65udxEXQTjUdm8MfuVRFYiXPYjbvGoDwnLvnxQkYHnRvWju36jvAKgJncUAuGz7yYIQ==
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr6269382285a.4.1796227130696;
        Wed, 02 Dec 2026 07:58:50 -0800 (PST)
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr6269378385a.4.1796227130165;
        Wed, 02 Dec 2026 07:58:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109b55sm15953867a12.32.2026.12.02.07.58.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:58:48 -0800 (PST)
Message-ID: <e1f73277-9f5a-4afd-9e53-6bd75059b725@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:58:46 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: shikra: Enable CDSP & Modem cooling
To: Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        gaurav.kohli@oss.qualcomm.com
References: <20260911-shikra_qmi_tmd-v1-0-96c1cca82f30@oss.qualcomm.com>
 <20260911-shikra_qmi_tmd-v1-2-96c1cca82f30@oss.qualcomm.com>
 <372be891-fa8b-4d17-a9d4-2d7becf1ad8f@oss.qualcomm.com>
 <20e8628b-4664-4b61-bf4c-bd25d7cd6775@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20e8628b-4664-4b61-bf4c-bd25d7cd6775@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b10403b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=8IBfM4BFXQV3sICbr7wA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: PD4jMhkucxhy0sTg3jgKtB7j7XcThQx0
X-Proofpoint-ORIG-GUID: PD4jMhkucxhy0sTg3jgKtB7j7XcThQx0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX89NgenJYbyOc
 cRIG/3QxWyGjLAJ6J9bN+Ca6V8lARMXzZi+OVCPn0BhinCHM5FJELG6pFXJjls8BqEVAT9+y9Ja
 pjNjP7s7ASmERwTLX8p1JwvXaUtAtEI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfXwWD4am9s8gEv
 1rCcfp9FPbLXPPfEiHV+gWKZX2I9OPyGDY9VGVHXuvBgozZr8+F/UNDBb8gmb78v3NlSlk4ixhQ
 Ylja/20zyvfLHjZ16rLbPgzK9aLlZ7ZijbySpNLmZAsm76Qz0qWst+WUePjEOHjXpDcZbHWApRq
 B0DW6DitVsDPG5pr2G4IslLlPsJSOUYhRInCR8tWnMjHnT1T78V7636hodhLz9lApXHrSK6jAVQ
 OSuIW9TXbWl7y7Y2UqKfQrdr8nRBtTBlF4XrEH+nC4fux6DQlPnCB03ocXe1R3QaFfSjW+K/Osw
 ZKD3BPAwLmNI9+A/AoLskRfcS73NqXpgcse2P1bek8okk9f3/qQH8Iyk/uNlJtMBlFCRt6as0fj
 kKaZcwiTcFRD+ZNgm0yzNwaXqMcC4wKOVUnAURUtqK8h+GUjFIL+Qv+xIaC/MouKCE9VQE4CZp6
 NQhYnkIQO+ryDGtA+WQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

On 11/3/26 10:45 AM, Dipa Ramesh Mantre wrote:
> 
> 
> On 10/20/2026 5:29 PM, Konrad Dybcio wrote:
>> On 9/11/26 7:03 AM, Dipa Ramesh Mantre wrote:
>>> Unlike the CPU, the CDSP/Modem does not throttle its speed automatically
>>> when it reaches high temperatures in shikra.
>>>
>>> Set up CDSP/Modem cooling by throttling the CDSP and modem when they
>>> reach 115°C using the QMI TMD cooling device framework.
>>>
>>> Signed-off-by: Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> -                nsp-critical {
>>> +                nsp_alert1: nsp-alert1 {
>>>                       temperature = <115000>;
>>> +                    hysteresis = <5000>;
>>> +                    type = "passive";
>>> +                };
>>
>> No "hot" points? And no throttling at all until 115?
> 
> For this target, no throttling is required until 115.

Lemans/Talos has 110=passive/115 trip points
Monaco has 115=passive/125=critical trip points
Kodiak has 90=hot/100=passive,110=crit trip points
Hamoa has 90=hot, 95=passive, 115=crit trip points

Surely there must be some reason for each platform having their
own magic thresholds, but no one so far managed to clearly convey
it..

Konrad
