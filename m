Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601270;
	b=R3RzGoWNQQjQ+gEQRHYMFAxsK0Qkg7ViCkqe0yZjnLyk5p3R031r4ptFxFqcB0SRLDOQ
	 JsdqujprBfgVFmUD1hPLNG6byE++TcAVFcZM7j1yLyfTu0ajIxdFvP8RtRT5Gdjf0CGvE
	 l3SlQyapGjJql7996tn6dupHsEIo7FFiKYCbXbTmS43qCY1ty/mFbY3yAhrP7mihLJbN5
	 fAYuL3XKZfSYvw99+0CoqHYwCHGKcfpEIYtmOWNgNbJ7Z1UBA3Ocy4hubcHG/9EHuyhdT
	 X4diF/18L1YwkbYHTZNZoNF3YJN2VAXz1j9rV0vQRv+Ea+VBjGeS9Poz+6M8NU/6xwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
	b=ZZNmxoX9Ojb7WfxPwCZHHGN9s3Hzvj/vaQEQJsewgITjQ5gb5b7ijNaWiBfipJiPnwBL
	 WsNXr4ayG66kIKqAKL/CTemczPHslSeyQpJHdo/lpkBLyuJuFlOpd/Hx0F8FoxHnex6GC
	 OML2m9LKZ0u8/gK+2QPWyCjpqCDM6lh0CosT4L5wxiI0VLFZ/OzRE6v+n+sm+hpZbPvIy
	 ex5/C/rTuiyKy/pbWqkTuKfb2Iv4MBgLux2E317LvUIIVg91KPuURArQhwzpomMEQugP2
	 Pcl+PnwqhREly7vFeOobPQPwyRU1prdRRK7+BrkJWUJu0jYJhEwRb6o94rkMzQIubnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eyF1ze6t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZnJe2bb8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2864C606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 03:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2864C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eyF1ze6t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZnJe2bb8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbX641139294
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 03:27:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=; b=eyF1ze6t3AznGipx
	3YPOR+y8aLjgkOAdEbwc9adAxKlPQnPxNjZvJPv5MgjfzQyVZGEcg941D6ENdGln
	n+xwG5UNXG9i6eEwjF3WgM6Qb8bdJsdXzil/enwhhAVhDvkJHX8Ucrs+zotha9JJ
	en0T2DxPg1GnD4bJqHiY6SL7eWnDXestcK4ZFD1U4VVGR94brk8FfXThvBsITwoN
	ncsXV0BCsuDJhz1MHXfRtxQNZCQWl9jW/gbZMTSo9FIh2vLUdJCtAODhRPAkmbKh
	xHY2EaReLt1nO2Hyn3VWyC77x6L8bGRr4UFAqEahSoWalOfDf6R6D0WtOafFY+th
	JB2jOQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpb3es-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 03:27:48 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso7532009a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 19:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798601267; x=1799206067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
        b=ZnJe2bb8X8JElbhO+NSFf9ykHJv9d4LQFU/aPciJSt7BCy2HkuN6VLWbEOHvXrOXvw
         TSYldMoMJvhFi3NXxgjlkB2SnyhkPw7IFjetxz8WBQJ+tgbO67bIAusH2eY1cEVi86DT
         CTWLEjsATM1X9ZpwGcGQJ2C6L0egj17Ofhf/kBV02RWvjK7wdZkBuMS9gXTf2plDiONg
         O+EhrlHFkvFja28COFvycWflXDjqXzx7DekagZiQ/Z+KsX2Tv956Uy+glR/xx/gtUPqO
         flZvvYs9OBBm8jDfIsZdwSAVwGyLO+COIfSn1hAI028W/9IRNjrIgzI0IEOdPB735ost
         GSiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601267; x=1799206067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
        b=NgJL1gSsBM3JQFANR2aKetLX/3/t06zj5zIK+nTJ+YdErQlxD+r3nhzFNTBM1u9/bJ
         90muLNpeZN33NHflEpHVXRWgCgoJNzdGjeaiUIAEK0vwVZYJMW2SN905yEs/pzUhddyu
         EL1qthDnvJwLRhU30sfjsW9Ar1Dg5rYAD7CdnYwvBq0XmDyYL+sVLYJTa48e5I8Hk9oG
         X94FSK/24jTROvMvLnk0Kpgk1jNQvfvGOGunaghXFOVx6G6Tu4mzuvrtDcobpsGCT5/d
         1Qrk2kFa66579yC36l8YiUbIJv4dlVVkVVtyYUn2ny3cPigxz64KrKFo0Jwq5ZbI8mtc
         Hwkw==
X-Gm-Message-State: AB4q+uHlVB/PDup6Mlq62WdEl1Bhv6CiJwZf5lqGkfv+lh3mR0fzjtiQ
	f0BPmiaVQrCQhZr+evcqrsA/ceEEpP9oHTYfIU1la/4vDY1BnSYefywX3WFEUQbQLtefhFpsRYG
	WqDqHGax3IvF57FyoR3QOtybFuZF1cJnHaWgngWKKtwwxwb6XdufmGdBPnKYFjv6H33qI
X-Gm-Gg: AZFdTZd+I3ZoEj9RE2sZQtqMW64Fu2R+QMCVOrICYHWluKvIfpJ9lB2/Mi47YYGGcS5
	EeIARHgucZ6UJh1yEn64DBpV88RZzboFzRrhEjufnUVUc7bWjKULF1Z/QmVwml3RexWnyKF8u9D
	SGepNpfMK7TAY0EKC8Dy0EIxfHQPaK6Cgj1WKkM0HISR5Nq4He21sjpMGEeJIo2d8GGe5DDQ7j3
	wvh2Mke2h1DUsfvTBvQ+Bkl1Vqp5hdSvS6KTBMnpoj7vpV8HOJY9YUiacvip7UxpC3VGI8WTm/R
	DWMKyJgn0E2iIQGc1v/3GobWq9Wpy3/qND5D3n6qbLSp0DOXp8Yhe92LZErFNbN3s2loNTuNM0a
	fqqIkY1zIQUavKFAjlbgx/Xaolh2v2zBntXmQnWpOngyxZA3pTxPhMlKc1HoSmNvkvk2hPu0VYn
	vsiQC248decM4QUfoH81BP6SKFFxUrcVG42l7n8cI=
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id adf61e73a8af0-430de2f0266mr24042015637.62.1798601267485;
        Tue, 29 Dec 2026 19:27:47 -0800 (PST)
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id adf61e73a8af0-430de2f0266mr24041988637.62.1798601267064;
        Tue, 29 Dec 2026 19:27:47 -0800 (PST)
Received: from [10.133.33.41] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm17046669a12.27.2026.12.29.19.27.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 19:27:46 -0800 (PST)
Message-ID: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:27:40 +0800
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
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Chia-I Wu <olvaffe@gmail.com>, Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-remoteproc@vger.kernel.org
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8TXpBAmxRG-fS0HuwbKHhBbYuIqauQeK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfXwWH1qgj3WajZ
 9wxw5MLPgqwWFA/43bdMrXhbF6OjZmobtdc/bJlqHlFO1Z5sRlTuRwDp4C1AcgqYWPTOSWZ72Yf
 tY/WMnfbUbuu9QC1FUtUMeEvcYkTJMY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfXwkIfCB/0aXrD
 dcaqnpTEKUD6G3sohOW6jeITw1EH/zVxqBew3tGgGbTlFL1gJhw+AwM3gFcSguMZ6AWLDSLHzbN
 Xs8aUYWVMFuz8QQQbDhQUeVT06rLayCiA+UJhkrOHO2fFIew79gT8XFx+bT5658TtlgPHl/CZcr
 UfBL/dfKSEy64n+A9ZwB9iwPzUVhybfGbiIQlzyDkaHagpeJFPTZo8eYCDcOZyMDPTWVUGJgS4D
 ZN87laVnXdmAEWeacTaxkN+gmLC/VTtWRdI0lEv/YLPDLGFO61T35rmcv2QfZxnR4A/2Mtwx8qo
 8IgAMVMsy9HJv3KgqZDteT8un1XK/kKvtQYwHJSGPr3GfIpo3er27qjsIFtwAt3ihPpN/zOhmpa
 pcXV8cMiRtrdkE/mXXlgyD+FtlvOpt5nC2mM89h7vBrGN3gsUAPLQb/mCAmIk7DFgzmwgW+FsZY
 v3M0uLJFyEMuHSqquwA==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b347a34 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=RW_WBB6k_gAAaxkNOjcA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: 8TXpBAmxRG-fS0HuwbKHhBbYuIqauQeK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300013



On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no

The code doesn't check EL2; the condition is "DSP has iommus and
firmware lacks GET_RSCTABLE".

> choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> 
> Assisted-by: LLM
> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> ---
>   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
>   1 file changed, 13 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> index 583bd58fc7b5c..3a743ce3d89ce 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
>   	{ }
>   };
>   
> +static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
> +	{ .compatible = "qcom,x1e80100-adsp-pas" },
> +	{ .compatible = "qcom,x1e80100-cdsp-pas" },
> +	{ }
> +};
> +
>   static const char * const qcom_smmu_500_tlbival_errata[] = {
>   	"qcom,eliza-smmu-500",
>   	"qcom,glymur-smmu-500",
> @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
>   
>   static int qcom_smmu_def_domain_type(struct device *dev)
>   {
> -	const struct of_device_id *match =
> -		of_match_device(qcom_smmu_client_of_match, dev);
> +	if (of_match_device(qcom_smmu_client_of_match, dev))
> +		return IOMMU_DOMAIN_IDENTITY;
> +
> +	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> +	    !qcom_scm_is_pas_get_rsc_table_available())

Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
from patch 1? If it's probe ordering, please add a comment.

> +		return IOMMU_DOMAIN_IDENTITY;
>   
> -	return match ? IOMMU_DOMAIN_IDENTITY : 0;
> +	return 0;
>   }
>   
>   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> 

-- 
Best Regards,
Yijie

