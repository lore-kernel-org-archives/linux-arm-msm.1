Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980084;
	b=3VrI2W5auuquvI2I+FR5cGQyIgxxynIM5C2rHpAiJHnAYtSN+ZAyxe3V3H92/nMJUY4P
	 6ItcYoDrJpOt8ABX14SBNQX+ATL3uUt98k/rkzf7h/DVmsuLOXPGMzje7/ZrCvHPf6PX6
	 sd+Vnn+voFzYdrfJsU1it0cXXLAwRpPBiVdYXB+hEJqJ5DhPiZN9GB70PbIcUS5buPT9E
	 evNmyCwt4da+CPBF2hKXHZGgHLMN241w6+PckiVzoegUS2PAKCHX47H9dV8yOH5wIUMUh
	 qVCcNL37ulY8jVbQj7T/KLG0PsYjilYrZNdxaQl4wiwy3my7pg1KhPXlUOqE3UEvhlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZrhSV2c0P1YREQA127hzV0+aivAqUbSnt2rrKKGCpFU=;
	b=biDk4bB5BX9coZm21Nf+ab2PTHhZy6c+aX2Hpb0iVwFB7iFXUukHgoo5jiYip/vriXKZ
	 ZrfDpW+5NWATUN4cjft8FNqUZLe/Mx+OwbUMrMGxLRVIyC/SfZ4+qzynPbySa3ZxnKkkC
	 g7PuHzivVXBgG3TQjK1iQmpW3yGP0ChgJx6nZT990YUfMw6pp7HknV7G7SOAv4r5w7FWL
	 D+nNUeq9SpoHtGsLEaHbpzCBYCWEq2iUF+k8IDWykdzoWlBljv7SDX3nR9HZsLWGXqc+T
	 2KNm40bzVJLBie0AG2hGCLUc3wyU7TGW3WZF2uSX5J46RIDD5auCxP2wpvAJbZ/EFBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OTnNFxPI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YDS2J7/X";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95650606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95650606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OTnNFxPI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDS2J7/X
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8poHn904627
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZrhSV2c0P1YREQA127hzV0+aivAqUbSnt2rrKKGCpFU=; b=OTnNFxPISvIekPwR
	Wf4lJUzw1o7togucYUHwL6jvoC3L8HtaUq6thnW2sfhbBiLOEPJtGL+PRkKrLjrC
	W9cCj1Qb9WwZPOqh+aKoa1EDV0+0aDT2BtehBdhQgt3j+KxYPvdfpIRg+uNO5hM5
	zeHDo6qFrgksKu22YvFYenWKZWzbAHmA4rWfkChcdjamRtf6I+D1TqcZfrspC7tu
	AOl9wnHF6a8Eea6flk1pnU/T8m5tLuNp1yszJDvevFIs/9vW6TEPmnnRfo05z2mY
	aTfUFG9mH9DV42u4XhN46bW/dovvs3WMT2Uog5MLpojGwPyhWHslmegZnHJ0vlW2
	GFaoAg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9qmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:08:02 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so2668511cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980082; x=1797584882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrhSV2c0P1YREQA127hzV0+aivAqUbSnt2rrKKGCpFU=;
        b=YDS2J7/X18fUEDMO/5L0dKwQI4LAOlqbBfHJSBThTQhlNH46j3KUhBita++zBIYylx
         1aaOAuJK4qVWvcrRG3WAs2JT5aLeVLZAVdVPI9D24y1g551RF4PEQqWZtoj9597hROye
         zvACtUZqEQztLkawpPhuyQcVVe0ACKOSrrAhOoyTga7YqtSZjnvDVrJ6eKfFwrREEW/3
         9566zjrRcrJ7eoQUgg0171VMk/D1bcO5sno1Sd4UekYRMTGXLVY3WTOBoKr3cKWIG+NV
         u3MrxF9OZymb6PT/rLBeU7fGMuVchLgkvaGflogpVqJVhnmXb/Z6zXcx6alLVMr2LQYq
         5REA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980082; x=1797584882;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrhSV2c0P1YREQA127hzV0+aivAqUbSnt2rrKKGCpFU=;
        b=XAyoA75f0RWfog3sDuDFDWwQ+TdVL1EzI+bxQK8W+tqiT5gjwFusz9o3kH0zd2BnJB
         TS15Nvdk3iak2zQeh9p561pInI/BpTvsETZcEPc76Mmwsh12wdygtZUFzrN+ceIdPmtp
         pXIq47PEuVgvgl/Ej9mX/O+95Kx6yp3IaPDjGhyrLTXEJV/wWZjoDFmxrHU3bSM1CRIk
         jcxrRkRjbfXsGb72i6ZLu6psMtONgIZGinK94c0JH24s776hHJlwYE6NbfnBXh74By1H
         a+chfjHPwKmX66csrj+ciTwhSP+CULRPXW2Y6U7uvCS5xISU16cZjjP6PsYA313UYedU
         hmAA==
X-Forwarded-Encrypted: i=1; AL+hErEdOfMyP6fJSR/SckPICJWcdzTbqHW6LSQ2S2tHiQgALesjp4pwJ2xTbdw7o7a5GQ+tyrcbjZRNCwhmm3Cu@vger.kernel.org
X-Gm-Message-State: APuU4Z+BLs0ya6gd7LhzFVLJv2chLFEb1h4jN/BX8gcugnwAPTuZBmFR
	Md8aY3u7UjdoKdsRPnntS4I46UObyLpHUOKJWtlGK1a0sM2FsSuRI6SuVbpbPH+qD5GvgYuVSLu
	g7PEMlp6/gXcdsXqCp31wbPuatVPyQl2C/QnCzp+XIuk4BJzomnrRj2dPPKOkJW5Huz0H
X-Gm-Gg: AZFdTZfEg2+3q6/LzYYBf4fH2HTZQb99ME+mJ71XhW+kygc8m6RkcD2bFtVcshnjjOC
	WB4okyh+aimwKpkAwG7uc/XXFtexW0IgyrFtg/vUH1+PaAFtx2VL5eMahjHai8Xmo7PwVB1N7/e
	2BuxWNidIIDqaEMSWwsR5eoBW1t6blizkehECSL3v7JLf0BKH3jETrrrgD40u2C/K5PKNGZ/Jfq
	d2E4jfVBKN0YnxRyvg1UQiE1QgioEr8CrDkD9m13E+x9BvTmhMnLteuduJZ/pp1W7SpD5A+cK/7
	lpt4yjTYm6OPa/AjvxpexrK5RPsknKJh7f+X4Xu9VCxyv6rFExCXl8ppO0HKjAg8WSUoTpx0R2D
	xY3/JfYz7ZHe8BNY2AqefANTQYLahOGf284GS4sPHs97jQArvxeYolnyXlNRJplk9cBeVSgM=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6395031cf.1.1796980081615;
        Fri, 11 Dec 2026 01:08:01 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6394671cf.1.1796980081082;
        Fri, 11 Dec 2026 01:08:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm60774666b.29.2026.12.11.01.07.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:08:00 -0800 (PST)
Message-ID: <40417f86-78cb-4bb1-86db-7f966a33d362@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:07:58 +0100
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
Subject: Re: [PATCH] soundwire: qcom: handle interface clock failure on
 runtime resume
To: Jiawen Liu <liu1298662399@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
References: <179598033513.2.3324784559138164822.pattern-ext-053.3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179598033513.2.3324784559138164822.pattern-ext-053.3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfXwAx3Dx7cQhHg
 OqerpDslUTVzAU25LFVEbhKtWvM01eGA0BJaGIerHfy/EBst9+00qZDAZLNkfeIoFbb5TJCM6wh
 YJlQ1g6BTU+VAbaUMzoEMS/P5O47nxY=
X-Proofpoint-GUID: iY-EASBQj-NGVjMa4qd45c-8hWvIMx4_
X-Proofpoint-ORIG-GUID: iY-EASBQj-NGVjMa4qd45c-8hWvIMx4_
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bbd72 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=HjLBbT4jfyc-jXdirpcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfXxJzsEZIqoQmd
 1+SuTtd/A0cNabaJejX2DXTYRZA//mKtym53M6oRbRBMKgYbLRrklYIR2430qr3JHgJ+F6cGeWP
 2WU0PZ/AojVPcmayBHI5On3pp9wu3qQmG209enbn5qNaeX3AZOK91vC9vc8dwJR3TBNHYv36mgd
 TyvjnTiDhnOZKSypxt85f9FSmx9FIvJAl2j1jxGwofkq0fTGt9pEaEjkQ0PDjMgKNlQoVGyBApc
 H0EM7i1IlEh0Bn1kpweoWIjyhUprCPz2v+FLBHMa8ffOABAqOr5QIIFFGvfg8d6L1xADy5Pa7UE
 vq61Sba1vZArtAhuHnP3FGXHFhFVNXEFS6SfO9XUhPsrKhoK5xhdMPa61CUAbdOWXPBp5N2bM3R
 isZHX/aoHiMXnjWkYgkHKx//pwGSwJQezfOL8+08SBfjhxraQmQxA4rkVw3UFo3G+Db5qvfX+0G
 WYZdMAZgjNDHMNXvyyA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On 11/29/26 8:25 PM, Jiawen Liu wrote:
> After runtime suspend releases the interface clock, PCM startup can
> request a runtime resume. On SDM845 with WCD9340, an RPMh active vote
> for the parent clock can time out during clk_prepare_enable().
> swrm_runtime_resume() ignores the error, enables the main IRQ and
> accesses controller registers. Runtime PM then marks the controller
> active, so callers can proceed with I/O without the interface clock.
> 
> Return the clock error before enabling the main IRQ or accessing the
> controller. Keep masking the optional wake IRQ before the clock call
> to prevent an asserted level-triggered wake IRQ from retriggering on
> failure. Unbind can proceed after a failed resume, so disable runtime
> PM during remove and release the clock only if the controller is
> still active.
> 
> Verification covered source review,
> arm64 builds of qcom.o with CONFIG_PM enabled and disabled, and
> git diff --check and checkpatch.pl. Runtime and hardware reproduction
> were not performed.
> 
> Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---

Sashiko claims this is racy

Konrad
