Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247182;
	b=YadQ39fnh3bkTqQ1yHBcJsHHggUYJVLA85e8osmY4i7Q9DiZvZPMl3ZWcbdsLzofVb/C
	 ea/XnQ26PauLSNNdEqM2TiizZGszo9seLkiGu1eU2tAsgnNXKF0klYsOQ/ojP65x3uAlN
	 U8YUcK//AYG1y65g0N0m1gO1ixzKMu+ibr/+Ii1cMOoBDdQxdVA70lpRbLKRJQKeSSniM
	 uDuYgV3/Oh6DYJpZK6j9UM4v5yx854xrAe+zNGk9Mj6nEosDwnFDHrNWibyTOAYck/AqD
	 onqvmODz/if95CXDH3j+JmLSyLjqQ3uVT3Fm5madNcM1ZPqKmktLXRO69KpVcNzD+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=erNtG8nDJJKTAcjiKe87pRCLNfU6xQSmNUDHso/H4Kg=;
	b=kVbHEReEaScPPZ4PqimG9cYgEbgOxv+lpXp/J/ifG39oTMbC//y0NFChZfetMS69vJyd
	 uZnreX2A6PCTR1GYkT+jRrbrP8y5G/R+ScTuP3GLG8ZFWwTTDAtbE+PNG9X1OYnqAUIze
	 yzsQFvgngTKbBvhQyAuEVklJp3Y181niKeIJfdutvPe3EkGtnZWFJpDka4bbUYzZQg1jg
	 YdMOh8rVeZc5ybU4Kk+PaKZjhwynN1Xg5P9LAAZDDjpWIO6fnxp9zoXgbhzh7w9HcydJp
	 HgMHjRLevChUoeN+sa5IAPBQ4g3hlKOY/Rhw8jfRrXamUyD6myTSKlzhriN2ABSHgBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbfWyewz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hXRjlBbA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F49606A695
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F49606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbfWyewz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hXRjlBbA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKmu1079082
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:19:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	erNtG8nDJJKTAcjiKe87pRCLNfU6xQSmNUDHso/H4Kg=; b=HbfWyewzyTACeVPe
	qAfCAjHTfzWXFbf06ZCKft0In15bIv59nL3a/NPHsCNud+LNbjMGZIDxuUdBP/3b
	tf7ANX/x+4HAvc5yy6ibzZ9MJclAZxLuD+hsy2IMO4pTaKj3GU8jwd2tLKagkmzM
	6Ocp5sIN1abRsReE0uQ/Jd+jqRLpU7SQ4by6Vh4rrCMMljnuQnHyn3MuraRq5EHd
	IWqfZmO89H+tjCCPQfHylr7Nx3mijOA9RMiTXnTTwGAHjcPeulXgQFMTVUmVhpre
	56mY2y/6a0/TrZpI5bzxxuryL4w0jVOZUYu3FQSKi0bNfHZCFOxtrnbvFueb2nfA
	Dg+XHA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr267-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:19:41 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so8659991cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247180; x=1797851980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erNtG8nDJJKTAcjiKe87pRCLNfU6xQSmNUDHso/H4Kg=;
        b=hXRjlBbAhvxm6Ytzq4Gt4eI9SoEMj5sMS7YlIarcAdwMk+KnWOAkIJc5LEEzacyixZ
         OBWyDfeQ5u2ARwqR5cDkIf8pzyCqB3zpSMZT+9s7OHNgXmbEbs4vDOrzF2rDub1BIiRq
         FCQRHPdRzb0MCcf93ZOw6MZX0rDUc5jv2KFlsSJC6v7KX9I/FM8/BIe3D5x7hLpu0GEH
         CfnxasexdavY09fCPyszgAw4n77xBhQdmNsoLSWkczLHArgvoS7r4stXy1Okhx9JXext
         ABEN7LJjqX15xoEqPcMQ2X8vdTTHArEWL7ZRyfB2Iz/OZ2QNl8uu0jWD2NnETgJ1P+Ka
         xNoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247180; x=1797851980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=erNtG8nDJJKTAcjiKe87pRCLNfU6xQSmNUDHso/H4Kg=;
        b=KP7/xRXs96fC9+82Z7hIfPGh0Tqwij7v6NkFxk5vaIY8SLv4IDVB0+4rrzRBkXagVn
         LmHG5kL9+0LAxe3gsfNSaq1t295avDzjAsAzVQlUygpocYm+NHlx52pf8MtnFK7yK4db
         fkVtdcrP6bfvdnvVzqTmOLLaqMGoKuT/dK+lMLLd8/J3h+xM9xn2oVALAlplNnudbaUz
         jjnzItCRRZC04Ulv/vUyvF2jwqIznrSEov/VoHIpcPVfEHz21/WZk8q/jz0YCQSQLOZv
         waohb02OhcTqsVQN2TbYfCqtjsM2itKSD3e3JubHtBaA55eGiQuJ7AadsFXPqM+y8ruT
         UzGw==
X-Forwarded-Encrypted: i=1; AL+hErHGb2/F4wssQV5dWiib6D84cL3x1zyFJMatLgemVVa9agYQ1uKixoWToIyfeB2LkQg3Sig1Vl7C9dxJYTSO@vger.kernel.org
X-Gm-Message-State: APuU4Z+UJ/FoAeTS2znf1Bm8EWi9jQ68cWQmgc94HyDH5rwqNrLG/9j4
	2fyy1V7sApbsfG4pDyIlNE4XLOn02Q17jssySWC77XjtGQbivac03sNSu8c4oX8HsHMPFTdQkhQ
	hNkFbmSPQHAgNZi6jgZGe6ILGp6hRkSU3JDw5typ7LhK+Hj1b+6Rp/LpH3lDU4vP5xcH9mASYeX
	OR
X-Gm-Gg: AZFdTZfy/cy3ZzjKUv0Rd29GX8xY+wqd23KJh6o59FrSQl/BZj4GfuUhUbD+Pn+0qU1
	VAdIGuo45wgPVm7Ccl0sb1KXYx9tiq0i5mImNd+WsPu6/lPkwJsZrjCZlCPcVMzjiYzsEA2HED3
	BztzJ42iwlhYERuNuVMREkYE+7deM+B3rWhUq1b7Ppy/tcgmcF/G7jwAIssynHiJrWf7jXQBHA2
	bbMKKWftq3CEAm1HDqgDszo7XXjrnE9lfwuTEwGk1MQFsuTHMbr3tI7vlbf0VdPYHWqjUgNYfge
	vEkUJiDGcU7pD/+pYZ2bN86dQExcDpGKOD6dTrbuV7kZC1ySQKXhbsvSqjWzDI8ZXBex0jR7/65
	MGlztRZJ9AdwCuv319di29hs7CluAI0pINz71Vw5GwVW6sv1mAdMpUcu8kjevBdZOhKrrt2E=
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr128704301cf.2.1797247179954;
        Mon, 14 Dec 2026 03:19:39 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr128703691cf.2.1797247179122;
        Mon, 14 Dec 2026 03:19:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a407fsm164485566b.36.2026.12.14.03.19.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:19:38 -0800 (PST)
Message-ID: <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:19:37 +0100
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
Subject: Re: [PATCH] regulator: qcom-labibb: unwind failed OCP IRQ setup
To: Yaohan Li <shunsheng1218@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Dan Carpenter <error27@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201070615.3115855-1-shunsheng1218@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201070615.3115855-1-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXwycqMx4ZxU0W
 fVNq5RxLRfwPFFK5oMwjR9PhlWsZnHT5iDkJYwd4NYCRvZPUHvd4kUxoOD+CPF5Mepym1oyDhHm
 Jj6Yycodsb1P0+gK6Pv1YA1rcZ3sInqUpjmAhxNwitFbxULJHpoK3IdlDCNzdoToGAn5ZgZrwuG
 l/aDyhEKdgmTLowVgMz12sf5wWqRfPnpRViE8vrvje3ULRdknpaaCcpIn9Jj3x1Kjlsm3hmBDny
 gHGDL/pbU8WSCgsg7IeyrlIQLvDm+jCApVNK3pWzIbDTLyDBxpiYhoBRVO4oAGEK/eExEE0qxfr
 WEx56htBk6YXn+iPMwQRBtJi20jIUiQlaM7d3MaQdP56zIBoCs7Y+lK/hOLQcVQ6keGvYxGrD3K
 7Er7L3dlnkNrRAyMHPuoZe92fbP/L6FGyC08a6XE9Drrok+z+JCWK2I1bHsmbLxj/4XXJ+cbFAN
 wvANn3HZg0RbRUKCIIw==
X-Proofpoint-GUID: IRstU0ifwr0EJ_g1rkMioQNZyiXxwc-e
X-Proofpoint-ORIG-GUID: IRstU0ifwr0EJ_g1rkMioQNZyiXxwc-e
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd0cd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=OHltUTHLaB8TlQOubOUA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX5aC37bK+VMPy
 /x8HzmNbQB71nh8tLC1vDjsaB6hlGmKjw4Mm7YbTpNt26saowM0VxY9qpJib9INHnu7Dc6tNGJj
 GVRfc6F4EQm3AxS3/zXjCLxMU3QCx5s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044

On 12/1/26 8:06 AM, Yaohan Li wrote:
> qcom_labibb_setup_ocp_irq() currently requests the over-current IRQ and
> sets vreg->ocp_irq_done before calling qcom_labibb_ocp_hw_enable(), so a
> hardware enable failure leaves the IRQ registered for the devres action
> to release later.  That triggers a Smatch warning on the error path and
> also allows a repeated call to qcom_labibb_set_ocp() (when
> vreg->ocp_irq_done is already true) to call qcom_labibb_ocp_hw_enable()
> again while ocp_recovery_work is managing an active OCP event.

[...]

> +	/* IRQ polarities - LAB: trigger-low, IBB: trigger-high */
> +	switch (vreg->type) {
> +	case QCOM_LAB_TYPE:
> +		irq_flags |= IRQF_TRIGGER_LOW;
> +		break;
> +	case QCOM_IBB_TYPE:
> +		irq_flags |= IRQF_TRIGGER_HIGH;
> +		break;
> +	default:

I guess we can drop this entire hunk (as a preciding patch) to trust
the trigger type provided by the fw


> +		return -EINVAL;
>  	}
>  
>  	/*
> -	 * Enable the hardware source only once a handler exists, and turn
> -	 * it back off if that failed, so that a later attempt can retry
> -	 * without leaving the source enabled on its own.
> +	 * The interrupt is owned and released by the cleanup action, so
> +	 * its name has to outlive the interrupt: devres would release a
> +	 * name allocated here before the action runs, while
> +	 * vreg->desc.name is owned by the driver data.
> +	 *
> +	 * Request with IRQF_NO_AUTOEN so the handler cannot run before
> +	 * the hardware source is enabled, allowing local free_irq() on
> +	 * hardware enable failure without racing with the ISR or worker.
>  	 */
> -	ret = qcom_labibb_ocp_hw_enable(vreg->rdev);
> +	ret = request_threaded_irq(vreg->ocp_irq, NULL,
> +				   qcom_labibb_ocp_isr, irq_flags,
> +				   vreg->desc.name, vreg);
>  	if (ret)
> -		qcom_labibb_ocp_hw_disable(vreg->rdev);
> +		return ret;
>  
> -	return ret;
> +	/*
> +	 * Best-effort hardware disable on failure: a failed regmap write
> +	 * does not guarantee the hardware state remained unchanged.
> +	 */

Please have your clanker grab the last 10'000 messages from the
relevant mailing list and adjust its style and "sensitivities"

Konrad
