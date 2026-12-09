Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811251;
	b=I+Kx7p+6yRWhNYIwVToF6N/qKTk5nohIT06TnrfwTL/g6kKnXv4Q3gFp9A4EoQ68LSfz
	 O14yxIws/bwn9b2FcoWqWsGxm9zHAyAWUI7V3rTnO6sm+2JyaUSavUFcFvk8ghPhZrvmP
	 090+bXNPFV24SDFXrbMMNejMzdqoaalWa3ziFCSoUmA58VQn8JXWIFJw9shNit/Zzvw0j
	 kCmkbRejHE99O3Tw94ywfMo9qtmUDRVqZBtrOoraA5oaBE9klsyH9dMbh25W/PLrVnWuA
	 Iz45K0koPSU/1buA9NavY7puGkGrYhfeSJT7LdcdboJDx7Bkca7WcePRPe54Wxk/ymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=;
	b=GXicmYCR0HUnr0ghNtKo4O1VsuVY8XOt90GhJPbEqnvHFQJGBlQmR4FAsPmjmru/mQM4
	 ii6JgnCsaxnpc9MJKGAb2kDZtSU4423hUr2WxKKxGATNIV7ADdtZrmexE+/9FoLngKBMo
	 FQMs/IPBtFSBsmIKBeG4zbEeipskCz7WLGT6kUtp0i3UokP9PyeOiKSF0yUo4h0R85u75
	 RxXj5vzKsoLbQi+FrUIDthEw57opaHBGnlFfY2KLN1+YBQCubvdnISGotIL0nWqJHFq7i
	 xrTx0c0TVDqskuenW8BIBmXq1EBsEZWVaN6poEJHv3jzPvx1ue4nhd5HtN6X6dI9heQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Op3MBllA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLoKI1TT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F01606A688
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62F01606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Op3MBllA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLoKI1TT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aTZ51111182
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:14:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=; b=Op3MBllAV99I2SRG
	P8r/S1R7F62WXlsRkBRhpm8KIWoAhxUXVlN4VBZkstLRDH1mX24UlVV5rtpLnCMV
	9uEZYyyxGu4Xz8MYjwYD1Mu/NczewwRr4FT0HzO8VYCVJSWV5GA8SrxfyWno36Cx
	q0pmb7XtiovJZwEIZDLrVYVe22E69Kkjyx6gGhye/sM4crFCUzEdYkgp8t23tsGU
	zV0i1gmUdwUyDzxEPmCaSelvzowsJA1dGoZ283Vjk736XZVDYQtSHrT56iClGuaG
	ZEOjyR1ecWTd02FnJuaXHjtaNN0XLJc32TdAxiT8oqufeF9Kw0aFZ7cRZ8kW23X9
	cHHbTw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1b1xc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:14:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso1779251cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811248; x=1797416048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=;
        b=VLoKI1TTK2T9LKc+vMvCi0NoLMTF8FANUZtWZAzK9Ck8q2KPrAky3PsbZZgrx5JUQ/
         Tn2ZHJJtqcxD8cVdnk3nA3HJFrPbhVzP4YwudCUhW1Qsjkt38bOCXtJPyRSS3505zXn5
         cwZYuxjC560lNukV3zPxEJZkOVH6pW64INFVNFVQQW5ABkXuWVqoVhuiVnXtJQSGNcaW
         guDMzrpEE6mrX/dXJAwxz3ykxJcUZiKb03AXt8NPgamfwRiK2DVxIXis57W2XVqT1YbF
         ABe58Rt6h5qGfuX8z46SNcIX/nt8z3Z2HOC8b0/Ou9PtpfEl0QThbUZNi/U5XrkzajVy
         K7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811248; x=1797416048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=;
        b=YQm4J69UghItEroNmYoyGN0SZ3kyESNxadNBO77QgiIVcPXy0oPP6tnBnLm6/jwEdw
         cAq64tEY9D/NeJcOxnNe8gEvJXZhmlYV+OQCOxo9JnvWmaof9FmCWAEKESH0vq0MesZ0
         lGrv/7WJ4YkMIJ4pXXwmmoJFm+xzrLHNWPh0G2KZuff5hBeIrGphQBcqWARNrlOFc5BZ
         2h3HF5FmA6r7hmHZoBEODtFs1MxPwyDHBlVV03i/GmlIHfjRyv5mZQ5dB/APY3ZZDz/5
         nZmzSXOFq4ZaiN+XEX3XfYLnMwGoSZD5YOLQCzE7rO5rMsSpUTjD2hxvxXmQ6TO5noyH
         Y8Xw==
X-Gm-Message-State: APuU4Z8EPhhewECFnTQ0WT7Kg7FmAEd6X8sA0bs46NVEvl4lCa5A69xs
	aQ2kqQxMakn+ljaQ/m9uX44BSFyrL2BraAkq0Dm+VUxPoLM+EbJqC8/yUx0DkMxv23PLYOJoIMP
	F6BG/JWpP5P8i97xWkivlkMIFGr20tzSCdseDrsh+G+tmqWjtJnhJyNBACc6UVp1P6sEB
X-Gm-Gg: AZFdTZc1PgmVccsFlxygy3aKKvi3mDNmN+dkpN1eN5gQNZ8Kgx7C26yQX0lk8JJ4v8Y
	ywNnPER6mx7HvjI0MnUdXL68J5QlfMQrXpi08S95xpKJCCmCACBhPPHa8cUCmKK24CWpozYOdxT
	I/YsI5imIMaZUWlvuml0Ki9dU866FbGtlFKTjGdW+rrOihQtk5tH/2zhXlgJzr/nE0zqreD0e4o
	zirBS3Eo5f63dkqsaDJvySGp4UrJWkGF0pzVMsGCCN4KHjwC5hqf6ZdLQ3+y5a44+WPvDbcEC/F
	qETQIzRBMVmhLcPTxrLfdYwx6eNlBMREMmP1BykyTvSuQqi158OJlVd5YqWBPEwGIyCnBc/OWXO
	423eYkD+ImAvQZdHRBGMrCaui5+cvYvYCcvhX61yevtBBF5icFzP1wgMYyvsBzHUT2Xj0wQ==
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr8592721cf.0.1796811248298;
        Wed, 09 Dec 2026 02:14:08 -0800 (PST)
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr8592481cf.0.1796811247875;
        Wed, 09 Dec 2026 02:14:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm65418266b.35.2026.12.09.02.14.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:14:07 -0800 (PST)
Message-ID: <227f4e89-ff10-4575-a629-351aecd62b38@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:14:05 +0100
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
Subject: Re: [PATCH v3 2/2] usb: misc: qcom_eud: set the TCSR check register
 before enabling on QCM2290
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261124-qcm2290-eud-v3-0-4f31aef8c1c3@oss.qualcomm.com>
 <20261124-qcm2290-eud-v3-2-4f31aef8c1c3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-qcm2290-eud-v3-2-4f31aef8c1c3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aEVL2tLVLbeEsBYyyMUcEE-xiYmSr9Mx
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1929f1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=hA1Jhnw9w4DzUfLgYGgA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfXyPyA1t5tATa/
 /fjF6tRMeHfnaZDlfhJtRxVHC9RzrOHAisB3M/fqYnICm1xWFuZxL5kTAIXRLufhWYsQMAiWd2P
 Dxe4lOVbsWxS0rSS6uAO0SRhIaY17sRzAptNu9iHBHM1gnj/WNZVMqPRupFP4lX8AKBGVmE85xC
 T34Sw+fReCJPABoe4PA4YxKvpZ5+3fJNFHwbBwcXPjlXVRDI/2cFn7VAFCxbBEz+qnvRO8sxn5X
 f6DhDbf3PXXHgHh1tx1WUlGesF2HdU7qs1gHrlh/ZV/8D/NXAzMvNl4AGOVgi/RN2eA3IPg7b7F
 DL8KOcwyWEKeOaTOjzXr2HKXccMWmE+8f1XifNUIM4yXezVjWlsYl89/4QGr/RRzbPFAwMKPh2n
 /gDcXJM9Vc8eI033fi5locvQrYUN4UeFgpgaeiNV5e8ay2m4vaigDGQB546VcdCWioKCH11vZdO
 TaAq3fy+RW9t+D061jw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX69f3mhovumZA
 nciPrUWjzvkN73qzIJltRlfm4g9jXv4tASW8T1FKEuNOxoSxaJjvR72vDWUWcIdLRw1KyUBkomv
 Prbtkk31orSb90YrykLZRxLLMesenVU=
X-Proofpoint-GUID: aEVL2tLVLbeEsBYyyMUcEE-xiYmSr9Mx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090037

On 11/24/26 6:46 PM, Igor Opaniuk wrote:
> On QCM2290 the EUD mode manager ignores EUD_EN2 unless the TCSR
> register TCSR_APSS_SPARE_REG1 is set first. Without it EUD_EN2 is
> accepted, the driver reports success, and the EUD stays in bypass.
> 
> The boot firmware sets that register itself (TCSR_APSS_SPARE_REG1 = 1,
> then EUD_EN2 = 1), but only when the device's debug policy asks for the
> EUD.
> 
> Take the register from the optional "qcom,tcsr-reg" property and write
> it through qcom_scm_io_writel(), like EUD_EN2:
> 
> - on enable, set it right before EUD_EN2, and clear it again if EUD_EN2
>   is refused;
> - on disable, clear it after EUD_EN2.

I'm not sure if we need to clear it at all, but might as well

[...]

> +	/*
> +	 * On QCM2290 the boot firmware sets the TCSR check register before
> +	 * EUD_EN2; without it the mode manager ignores the enable.
> +	 */

I think this comment is unnecessary for the driver and the mention
of the boot firmware is only confusing - it sets it that way because
it's needed and so do we here



> +	if (priv->tcsr_check) {
> +		ret = qcom_scm_io_writel(priv->tcsr_check, 1);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	ret = qcom_scm_io_writel(priv->mode_mgr + EUD_REG_EUD_EN2, 1);
> -	if (ret)
> +	if (ret) {
> +		/* The enable was refused: do not leave the check register set */

This is also a bit claude-y

> +		if (priv->tcsr_check)
> +			qcom_scm_io_writel(priv->tcsr_check, 0);
>  		return ret;
> +	}
>  
>  	writel(EUD_ENABLE, priv->base + EUD_REG_CSR_EUD_EN);
>  	writel(EUD_INT_VBUS | EUD_INT_SAFE_MODE,
> @@ -65,6 +81,9 @@ static int disable_eud(struct eud_chip *priv)
>  	if (ret)
>  		return ret;
>  
> +	if (priv->tcsr_check)
> +		qcom_scm_io_writel(priv->tcsr_check, 0);

Let's check the return value here

Konrad
