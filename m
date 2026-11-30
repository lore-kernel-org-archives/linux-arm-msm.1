Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029376;
	b=24EDsWZFukMNOf5LIElI5FoJBY3PR+vv3rmuhU1FTBnxT94OXFs05G6sWXgvjFG8RQ5x
	 kR5lKjb6sGnyGz8pCSsn2zihvTBpk6NkggSJT3nET63AG5QWjoW24AfcVVJsN7vvW8be5
	 /gED3Ve5XxpWxGsPNawqlIL5pTvRFqDQtfeHWxVBxLcF4ur3+AC301QNSjALq6u/eaorp
	 qdSlpzdLn2Da8WbASPCMFqolwM0gI7fnorG5uY4EEjRnqk3MJ72fjOxQusFmfralVT3zc
	 CyZ0a51yJ6r137ECAmD9SAZdIyMq0pZkD7PyhXJQL0DnsFbGTueXI2uNkVZH1cfb3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029376;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b+E7taCIQky2d6C9VSmuRA7BrnEkbcX7oKAtJBzXoO4=;
	b=xETEJLdgAENcJRkkomzxqyaRp4pEaGKFoIvnUNDcsS1najT1yR20yLNoZdiUqA91gXlf
	 caGqVrFCqn0V63+NYDx1wXA9pTmW8jmOjLgadxhg6MCtNDwG29TQz7EwC1aET2/Dyk/9a
	 tTx26SsQ1GMcpQ5f6Kl58U/RaG9Vcln69KtxpF/GUoFzZo7HOTY7feh9vooo1AznIB81z
	 603I1cb2RH7QomrHEvEy50jLzOPM1LGSRy7HMD8QivPhOwjQ069oNvCNcRAYeDOvcBY5X
	 15vWGfXjHC8lZh8XCxdhGOS2aAMGQzRNohxcgffp2gywjYW5ccv6vgvA26gBdn2LDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n8JPbxuu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VindeAsF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945A8606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945A8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n8JPbxuu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VindeAsF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HJxe3367576
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:02:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+E7taCIQky2d6C9VSmuRA7BrnEkbcX7oKAtJBzXoO4=; b=n8JPbxuuc61CEFLp
	YlT90LvLQXH3PBpUt5kdrW0D4nRgVhLjzSigGmzifi4doud11g01jWXu6LwVvO7e
	5yWqcv7DSssondPYNnzXhx2pwLodSMgKPK83tgIwEwysl1Ktmd28SBN820JyaQT4
	EqB/Wz/ZJlSM1A7r1mlmwPJfqVL22ne8LTMlu4GRKEMB+9eiwQsDkSS3VOXB/dA8
	pAP8qF4W2ZgbFWhnt83UkbReRiD+VChFXrcef0/naxoPp8kv2p+3of5uFgEukmAE
	D+nnLMnLtKsIszRELx5c8wKkOWOsyLDGokWFZP7MnWA4zoTPxBAQNo/p01G3sRG8
	2fzp1Q==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj06d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:02:54 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-716edfadfecso249350eaf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029374; x=1796634174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+E7taCIQky2d6C9VSmuRA7BrnEkbcX7oKAtJBzXoO4=;
        b=VindeAsFbKtkoSV/d1RPt7+s4wEVZO31jy9co9k8Xue4lVkL5YOMlr6akupC+Vhf6W
         7vCZc4dVwJMqjYGXJagtMQ6yuHJsgmdHFsHeh0jn06wR6/UCEmHVmeTurh3JEc5tpw79
         pj6sJOCPEKh1F4guLcLko0UmF0Aj3WIO7ha9hcXnQsEhv6gPqwzf2Tf8BGEmuKK6OFjo
         Hwoydf/y8JW8QXURPVmHAR5g4EHhY9AYcGiL35jDStlyf3DN3gj16MWwUQ2D3SRMqkFA
         MF6AlqyGcszvSJFwRyX6eELQ4rCB+/2m4gaIk53uNXxIXTUlGnnTP1I/ZtAs2Yg5VzpV
         1ZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029374; x=1796634174;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+E7taCIQky2d6C9VSmuRA7BrnEkbcX7oKAtJBzXoO4=;
        b=iu2dLFy8Tl6M+RIbnuqOSzmZCENmtxbYt89mpQWqJfHdGznM/6xGDp6U9zFMtroir4
         lJMKO73QrU4XmlOZlKR7qm4bGay6tjMDGFoc/+w6TfJHJoP5SR+Y1usPqyG0gFfBh9fd
         TTYkX0ww6qYxspSI9HZqVCjqP7Z4SOdf/7QuxL4rGvK3HNxhKrgmFe8NeVwB/0XPNo9q
         ln1TH8hRpiHJJCnGJOa1txAk79ZcfC/y6J8SEFnsUjR0Umk+/ht4TXVKZUJmzEs2KEAW
         BAPkrqcCLyV7SKDtLzra8ioeAaWqSxPY4/cZyeqNIyzUSMHsA0sARIPjv6msO60+3tF2
         p2sg==
X-Forwarded-Encrypted: i=1; AL+hErGB5sz4S8B3cXpTTAS42pXqm8pL3LUzFh3aRO2ObZld9gWYoKxm+6nV+aqsNp0KqJBw/Tvtsc7D3Ff6RLtc@vger.kernel.org
X-Gm-Message-State: APuU4Z+0zJ91pZL9l/zcSIMaenzb/n3iOk1Do++Fakn1CC7VQhYr5LTF
	9urUnyCQt9fjbWanZ6qib491gc0lCc+2SyV8mMz5NrLBB+pbPuOh2PifLtS8DWQIMwm1gJavOFX
	LoBGYoO9PHDupMCe9ZO+HuIqBo3svQqiqRK4T+9DZ8sNP7MIT1lSrUq3IPo6/ysf/CbA+
X-Gm-Gg: AZFdTZfyR0qvqmncmNQvWIHCnGG+NCgRD+s8cIPWOagUs69D4GHrq64vMmHM6TDOjJt
	jlAtrsySj2LTBDWP3y4ZmxgPGSotVXutbYq+y3mrTuYpcEHkZGMPXUFlgni3344+xZPbtyPVDYb
	z+9qmLDxvqUIYopjmLQcfNFrTgoGTFDvyEYTIm43lYTS5NmgTqOBGU9SsUrwUzQijSbqj1C5Ria
	sOClHkMzfSDtAG5dDMJ7Nj5qQQgkhJfwUwC31qL2gT2GCAPUoE/nUJxNIl/BAQDtMkH0egGfNQG
	zBmEwmsYjZDZimAPfsMw9MyUzwyRKxlaA77STmG8mYsPs5HnaWQvw8HmOs0g9RoCKGvKahbnEEv
	LH/PpVC055bvtPzGckvH7x/Y9LEnSp0d4r7a/rdkTYSAXIuOzNfTsNozUhFRFU7jlKgVXQIQ=
X-Received: by 2002:a9d:7448:0:b0:863:6bf7:c262 with SMTP id 46e09a7af769-8636bf7c46fmr19864281a34.3.1796029373637;
        Mon, 30 Nov 2026 01:02:53 -0800 (PST)
X-Received: by 2002:a9d:7448:0:b0:863:6bf7:c262 with SMTP id 46e09a7af769-8636bf7c46fmr19864256a34.3.1796029373280;
        Mon, 30 Nov 2026 01:02:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1125639866b.58.2026.11.30.01.02.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:02:52 -0800 (PST)
Message-ID: <58e5d667-d00b-4e45-bb69-6a275d0c6655@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:02:50 +0100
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
Subject: Re: [PATCH v2] remoteproc: qcom_q6v5_pas: Don't mask shutdown error
 with SMEM lock bust
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org, abelvesa@kernel.org
Cc: quic_clew@quicinc.com, quic_rmaina@quicinc.com, konradybcio@kernel.org,
        rajendra.nayak@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261130060331.534850-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130060331.534850-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX3DukxbimtbNl
 hPR+M7qOTigU3H3vXadg1CCNI4tnF8Yt3cBDY33H1k673AyGwD03KRkI9zQisl34AjpeM5157Bp
 JqC9DFShp4J3Q1MOg5b/zFBN2PVez8i9RsdzUyTEpMwwaezj2Y8qDMQgGyKO5na69deHlO2y56f
 1YOnQkPR+DQCM7b9MKm6aR1m13zB+n6KHYYWT1OsOk77HQr5QctlC5Z12AERcwKHnC8T3vH6ZPB
 c11T1CpsVSnnLZ2x48cC193FI0RWcxiGoUFL3Um7zG+JVGJa8J8TkKft51Ny1bMrGyd7Xj9sSGj
 ta1125ND4qP5WOjei9Wt+PHFR32R6N6bA5XhFU050Ou5VkMwpL73yv/GsRxxTuR8ukruk5e1U4k
 7loIlGlC0AzE0yofxvhW3AKbhIiBOQyffi5pzgH9xfAsyK+zW3feadoC+ZfR5uG3F9P0YZQYBZo
 sEBdY3ew2GmsPFmiYug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX7H2/0uBe1DRw
 yf+xGd5QFNOq3FtLkF6nZbn3kKUPcw1q+Ot89QlZp0v0ERPfvRUx6vizyYbxACRLjMmLsrEP6Nl
 r3RsRNtBMDJYG4H2byhXW1cxDxbAs1w=
X-Proofpoint-ORIG-GUID: MyrQVYzEJKn9GDqoQLpjWNu_BGKTnMYP
X-Proofpoint-GUID: MyrQVYzEJKn9GDqoQLpjWNu_BGKTnMYP
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d3bbe cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=WtOPqXXSxKXoanhK2a8A:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:03 AM, Gopikrishna Garmidi wrote:
> In qcom_pas_stop(), the return value of
> qcom_smem_bust_hwspin_lock_by_host() is assigned to ret, which discards
> the result of qcom_pas_shutdown() (and of the DTB shutdown) collected
> above. A failed shutdown is then reported as success whenever the lock
> bust works, and the caller carries on as if the remote processor were
> safely stopped.
> 
> Commit 9db31edf92dd ("remoteproc: qcom_q6v5_pas: Fix error masking in
> qcom_pas_stop()") fixed the same problem for the DTB shutdown but missed
> this one. Keep the first error and only report the lock bust result if
> nothing failed before it.
> 
> Fixes: 568b13b65078 ("remoteproc: qcom_q6v5_pas: Add hwspinlock bust on stop")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
> Changes in v2:
> - Drop the Assisted-by tag, it was removed from the documentation (Konrad)
> - Link to v1: https://lore.kernel.org/all/20261127092656.2064915-1-gopikrishna.garmidi@oss.qualcomm.com/
> 
>  drivers/remoteproc/qcom_q6v5_pas.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
> index 232bf9b349cf..80740c1bdb1e 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
> @@ -464,8 +464,13 @@ static int qcom_pas_stop(struct rproc *rproc)
>  	if (handover)
>  		qcom_pas_handover(&pas->q6v5);
>  
> -	if (pas->smem_host_id)
> -		ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
> +	if (pas->smem_host_id) {
> +		int bust_ret;
> +
> +		bust_ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
> +		if (!ret)
> +			ret = bust_ret;

nit: we could return directly from here

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
