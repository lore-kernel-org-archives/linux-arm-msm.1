Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425842;
	b=i/YZ6bMvO14PBj8JIbb4j/jX52zJeQOx81Adc665bm4Oi+7k+FLSykyT0AAn9/xs2OLD
	 UcwsgiQPzi8cKfLeaNavf0MbuRD14db5ufExGZXtNvgPjTRoUnq6ecyq7vvkqJj1/75sO
	 yu2qXzeIqBM9rpAWEC5oDpC88HHiBDSsvYjiyl6Ib1x6SJYg59evm0PqtLWT6TnmO88gm
	 qGQl1ltgzNVFK7U0VBi6g50a6b7uAiA59/jBYCcwrWrbctCHv4cA4Gdetj/TasAmGLu39
	 sfyKjVeJMWTa+xDMkMMeyVualFB7sNEQNqx+XTAzLO41rUDDQO0rJtzzbs3msZeNfVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gyXvHmnSN3L7/GuUtkuXWbHk1eo80oMczaf3ktrmd7Y=;
	b=BxwKMQzKT+RMQTowIoPnJfozb9MHMHUz2M4cmZK3V64xxU+V8lCXao0oMdGozHzIS3pb
	 +/CpL8UOjhqSaClFUMNhUr3qqd2R558dDupZFN5SAHecQqWrcC8sge4Vtc2oagN7QLky1
	 lSq1VCE/XVjppqCUSbUwUQUODB/B70+BGNuZ6IhFLWfnjDjamEbvpvbWuOaA/zaJHRYpm
	 Kpa2+Jlg/aNVOmiCGqfiFKcq5RvV8Q5MJ4D7ZLYSfokfagMK5P8STIxpBHM2M2TMnraxh
	 v3uXoYEVUi6ixL8YMi0TipHP5R3AUIRfQW+SwO+7MyB1oJhSOapzDuHTnayKTEAUuww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YzWfxVUD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXjzFTHF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F360C606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F360C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YzWfxVUD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXjzFTHF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbNbu2030888
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:57:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gyXvHmnSN3L7/GuUtkuXWbHk1eo80oMczaf3ktrmd7Y=; b=YzWfxVUDIe5sd6Dj
	XBo7Nm8UVCZtZICayHKP9Bg4N3JfBLpjMKk1PwamOasSrp25cpwOrV4VRTh3pi3f
	jRIzOJdw/egMOd+YbsKWKxvsLXcHm+/0UjJbDCt5ifO+FUJWsNg2ckVeiUiprpzV
	O18s0LBbUMO7ZLzVkfULSERnC7mvjFQYtMaEhVGxMhzNMGtBobnNgHdW8M3JOkS+
	GLqiwlIMVqSGfrKo51DiLZ7ILxHbuK2ttmR4U0vT6GlsiSeYblV/1b6qBAsolsaz
	6BgLf1TsvP4WsBtquVMF9gxvdz35DGF1MBjJZvMYTieBzeRMBELe1/xa/Qqs6dOr
	pT7Ivg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjhps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:57:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4520490a6so428369a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425841; x=1798030641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gyXvHmnSN3L7/GuUtkuXWbHk1eo80oMczaf3ktrmd7Y=;
        b=DXjzFTHFs4mB8Qn67PAnH65aJeRs/RJqRnknP+dPs30ZzkwSaVL0NIFAihPVtFq4+G
         rrh0AlkTSAcRBKNo6LqhHlRHLjKKBVHOFTB30t6Kr4oWBAppLDIvtVyfdZKSURXxVlUw
         lcALa1XiQ7PUwlPjeSh7yPLy1lkICJIWBsxu3Y1pNcYhVoLHg1fa/6oE4Xr+YP9YI5Hr
         vc2XayHL88LV3zX3fHNKYtq4HsRNQ93HdIK3sXglC66v/aqAJJDW1plHLNLfVR7Wf2Qt
         41vy1Oj+sXKqrwW8xHMjEJgG4U8PELI72xnehf3wuSwbWWlPV3yRJsNFnfy0JI4oyPFi
         x08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425841; x=1798030641;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gyXvHmnSN3L7/GuUtkuXWbHk1eo80oMczaf3ktrmd7Y=;
        b=TUEQyqDv6kuwKRha9Lg1Sw3FqjROz4syevpPrsNLvPqW4DtlbcCLFBQcD8VP5pI085
         3PsFo4By4qtQQjsCDEsXdM9+hVxL8XuJnAceeWJ6ejS0V9b4TMaCI4Hes4RUuhDw3McW
         lHcD7txrEqFGMJH0/RAuhOCfLGhqwJNUejZbctwsr9maYGlQMxYbEyNBA0poatzL29kN
         bn086qIBSX0vmj5zjt8vTmJrntLP8QcEH6RBkPIFIdgJQo3rvIeFXmVL+EhvhiIrw0Sn
         Sgx+Wa6EKoMjMFixBwKR1V8lCG/Dak7vA2Iu0SxhXs9LcrgQUO0sqlUSiS2qeFKnIDK/
         Yv/w==
X-Gm-Message-State: AB4q+uE64W01NdEysqQvyQIWA52Vp6EXsAJslG63Hi5QD0MDno1BFHeM
	LEMkiHSwb0wc+ix1vSJPwpd1uQR3EcyYiAnQu4/p9/HrjLf82d9S/2RKijVz4L1uBrO8XTqGWpS
	Xf9+eLoTM1GaxUKPmCcVIqMmYGwsYgPCySVnVQ7nwkecdLWvbmhmiTq87p9YricVqO8Xs
X-Gm-Gg: AZFdTZfm/jvRhIc8Xk5cIWA6r7nm5v05j7gvA/551R0wQNZFOCR4ulpw3bpHRqMelLy
	O41FTSjHgVXwBf3wXOT0J4GfUaYfXBBcQPgHnEljY71Eq3dVeV/UnQyg6V/q8lKKgT4PPmLRUUy
	ER/i139qpWMETklar0YKbTuCrZFMQfNgJmBcZFxRTeBiY3RJbGnTrrqhkGXOzj6VVCRy34eg8My
	4Pd4YLXjxvnOl+qO7dSLmwjGNkWWMiFm9vC+kJ1ksQZ5dNXeO4X5KEU12tv0pb7ae3qon6Q3r3K
	Z5rtUzY4YOrNMAqOAE1V0VM3HW3KfBgmrjwgeeLdquQUAFkAbE3HS2RhwZfcJqrT/rO2suFQSh+
	Uyqn4SPBQCB24gVDQvMOppRxvNlbzb/1KjXMpKyVb5DqGfC2wBt6sm1a6fhhk+VKt76wVS/A3Kx
	2uBxO1dprjELTUrHUzE6bB0Nb3AlyMWlZV4bN5MnP1pTxEiTBOiGxgpE+cnQP1bhbv5GmB5MiIu
	ug=
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr37553515ad.1.1797425840538;
        Wed, 16 Dec 2026 04:57:20 -0800 (PST)
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr37553125ad.1.1797425840024;
        Wed, 16 Dec 2026 04:57:20 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc4c0sm46970375ad.72.2026.12.16.04.57.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:57:19 -0800 (PST)
Message-ID: <66905ebc-59d1-4806-9e88-f82d59f9c177@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:27:14 +0530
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
Subject: Re: [PATCH 2/2] dt-bindings: qcom: geni-se-qup: Add compatible for
 SA7255P SoC
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
References: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
 <8af454a5e2d7743d51159b5162dab09b21bbb7d9.1797397676.git.ninad.naik@oss.qualcomm.com>
 <cead5cc2-e0c3-4f04-8424-4ff87c75ce2d@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <cead5cc2-e0c3-4f04-8424-4ff87c75ce2d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: l-psCcEKvmKPozpHGX8-WToimxxMcbEk
X-Proofpoint-ORIG-GUID: l-psCcEKvmKPozpHGX8-WToimxxMcbEk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX5yzEIM1iO4Xm
 8a/6OIjT0j/SdIqSLE1XDkVqniLKHHDFxRTpueMzrYCEePpibfSamAVLD6UxeT6UsS1uOsEVt6C
 55YowQr9lhT9TKcMugsleVIhU7p0AVU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX8xqJTbvQDrKO
 MiYxhBaJ3XSGdIMqy1P8/EoYN3S6caZXjWPQ21KXfAvmYBvX6rN0fMfa5d3o7PT4iRCT0P09dzy
 NqWD4NMmyNU538av3vg9HPFrfolFdhBQEUk5mx/j3l1BPWwu1BC3PmBXXlZVOnFKgJqTFgXxYGk
 KHQyeeNKd3/gbZs6m0SoUuA8ojVcVJTCz92PwT9pcBveyemrs9dyFS+PachLT2b1YCX9H52OKB0
 ov9rTWeaZzUDLHpwGks0QWf3UQqqA2exLBoKPBEW+np4GX8LzNuiOhqq++bZBtZ+mdA20xmJa4Y
 V25S3e89jH74ch3DHyLVHu6PzFHOa5IaJ7rAuqMshOMkpaoB6CI1BOsvO9f0SFaRCxBO7OoT3FE
 +fTH10ZY7wHwo4qhABlcM5+ZE6OoDHqQDp3JNMqfMi2Hfqfx82kSb1kV9WOKGsw7sfvvb7AsqQA
 DW5z9cBrvuyrIUROG2Q==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b228ab1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=mRI8T-vo9gPkOlq-E7EA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:25 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:47, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document GENI Serial Engine QUP Wrapper Controller on SA7255P SoC
>> which is compatible with SA8255P one.
> 
> Same comments.
> 
Ack. As for the I2C, SPI and serial patches, the commit message in v2
will explain that SA7255P is an automotive variant of the same die as
QCS8300, with the platform resources managed by firmware over SCMI.

Thanks,
Ninad
> Best regards,
> Krzysztof

