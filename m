Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395788;
	b=BmOMLFgNH/bkdi6QZcwXET+uPCIWLH/jKPcazyRhd7dbiccwbPXej9bdYlVx105Ell8t
	 1sQyFLdUbqTQh2HFbQ3fp++HxHXhlGazjBAukPyB6NsHWQlkLjfiFEc3SpKW0HkBmv1/o
	 JM9RUy/wQZV5utE83ybthfFOFcMeCy/zOWOmpYK25Ka/VPKaUriORpncpjW7nqLyayALW
	 IQFH2yZvD0dIC7PSAs/n2bhUtoyCStJkys/uPxsFSlXubbNSvn10CSazEfjO7DFeBjfXv
	 s+YadDTFF74j9PH6gpvWYsQ1UsnfC+M7y32b2THQsU6qVbKAh8qL6uLy9NyxRPy2wRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=;
	b=uxcUvROin+Wb+BmKN1T+T/yCDPN4lYzDjcJj+oETLpczNFO147fUVxbuA+lXCsN2AbCE
	 L4DTWw5VRjWwBhUikHHUnr9t6VZB6B31QhP6UK5bQa3qud0muLXdtOoAAnRvhLtkeN+9W
	 6YxWIG0O6ABkooTezYWZCH6QYtrOPzWpy7ESMLesDh8AwanFzFEyESH5iqVyi/iaqUAqz
	 /H57r9mMfnFli9hzMa486j8PRsQwvSqLgsiYhtZ7ttf8Wu6elTIay49GLtY5QRu58UV8z
	 zVH5J4oFNQ7Oj/+2Dm+P458LtXp/wsqykMDnKGwMVp49Jc59NwjHnoa7U4IkZsjrkIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dI2/HQ5s";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i6Va+USa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81801606A688
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 14:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81801606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dI2/HQ5s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i6Va+USa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ER2t03960710
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 14:49:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=; b=dI2/HQ5sYVS2lpm4
	ZdkQ7fTsI/GccH20M7nQF7xUDRkmA1VRBz1KZfMz1f9zNZa9aRewLG4MAG8qSTv7
	GNjNDsR+2Uy7V5fUkAOvptGTGBEukGOkvyuWPR3D74+R80jY9U/O7mQpQKWg3ng0
	nk1+Y58yMP5oUaKLjMcmG9P6FIkrmqchNdwOgZbpRppENUfkVtWwk4WdvC8DY5yW
	OhlpJUp8RU0LIbnBvm31ByO+Uw/7ZgzgCMiOVcBTGy8zUnJaCIS2TGVZ6JZa96Ea
	alQIb0c6zD0tffp+HuqwMMhEibxkgxQngn5hD+QYR9MrTs0d8xUAg3uNG8VubX0z
	M0vD8Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s1rh8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 14:49:45 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9907de400a6so57974241.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 06:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395784; x=1797000584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=;
        b=i6Va+USa9arlldZup8zgbIrvt+TA1UgtWOTgJWcBiSNF4S0Iyacn2PHz1YbfV50lul
         D1A5iGYuFuwBcX0fa2qjRcvu1GXgdkfT3TTPeTCbt4emksEt83A5oTvxr2KwsDPsm6vl
         RLtLKCsMY9V5Ywm5ZHtZdQz7HGEtgwUOaKoMXu6zBBaozspS7Jp2FmDNNJEs/os9lLPl
         UbRfvo1f/Da+zCjbyjw/TPdsYx4ryHDWGKF6W+9XrLZ+ZoW9Us3yJo5YjNKKDjHLoRhj
         tj6BsjZwOOd7tF90Vv0QMTJh5yp6VPwZkYbxx/W8bgz7HU/3pfKwZUs1jJuTeGZYkAH6
         RhDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395784; x=1797000584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=;
        b=KboGXVI77R+pNWTI7Q2YjvjZNt7DYpqJLVJXL32MlC13cA0yR+3AxaHMjxJNcvekp2
         sgZeiVYh+a01uARl7de+emHD56PJDeRLKJPx7x6mYGa8yvVZVlpecRlRBjFhSKQXk4mN
         HZ2jp260l4bhZrRH9K3jGrC3AietvUPD6MU9wtYHLUBAGTJnfTxjPHWvL7EQA0leQf4A
         iSXmSRoh1qOxbytKhYmjPJUMKp+d+dBc+QIbC+JnRl/VnzGvsz3iH9+AViDDUMaiOrLg
         1ZJ+osY3sj67n8EMVuzxNwAKgzg85I6SWf9Il3VOpKLrSSgO0twnrdxI0wpIfoF4oOIF
         3v0g==
X-Forwarded-Encrypted: i=1; AL+hErFX5g4EWyTjqEaHyki1zd/hs1+o1mYBJ2r2jmcz/nvR/N5pPDZgTRhwr7Qx20UfTVphqhSD1n+XCVfvCGPB@vger.kernel.org
X-Gm-Message-State: APuU4Z+vwKdFbFJMfKx4RaIlqBH4YPGheLn0EbcXuoWvn7E8dQIBHFDi
	NtLVXiZMtIig2l9mbFtdoqBlEpyyW8WClMc43TbxXRbp6Tt9dYjo88ylDo6pZ3sHDJSePDZIDnn
	mg8kD0cS8qSNz2SOIzoIuSdmzmVvW9jMfu4D04eLvh5/rciRJe7Si5zWEOwAdiuLY9NNx
X-Gm-Gg: AZFdTZd8UddnkeGWOqPnUYT7giXO+Gbi1CxZrUfFHxOtCnt3INch/O1r7nGKVadCMrO
	Y7jjdvTG3I1B9yVprDWRFGl63oEZPdmFETRPdHvPHCBfxuRjiqrhtnOfheEZbk21vbpVT1i/KkD
	JYrGOkqgpf2z13CXc/+26Li5wPRshPvFTsfBCLSkUS4QqxKw6fBPeHz/mFgkBhPxBPBOLJRJeQs
	iDgUaAkvxqaQ7EJTBf+Fjvh0S89Toh5ukUpNLCD4EXdBvEjJLNGGVwXAiqLQUHlFwFdu3oVjhkR
	fM9lXs0BNDUhrUY7H5yhmr43vf65KenhvSN6uQdkgL18p2yH0W5Mhj8Dl9XFY3x67eboqn+Ltmd
	mtfX0RcbDwncN/NI/9ko1/6LqZoGL+Y9SWzLw0payDUnBNgw66XZi0y0rby/6ERs/2HU1ONbIJs
	ykCBWN3ip/NEU=
X-Received: by 2002:a05:6102:6f05:b0:7cc:2152:4f72 with SMTP id ada2fe7eead31-7daec54eef8mr1449991137.1.1796395784129;
        Fri, 04 Dec 2026 06:49:44 -0800 (PST)
X-Received: by 2002:a05:6102:6f05:b0:7cc:2152:4f72 with SMTP id ada2fe7eead31-7daec54eef8mr1449975137.1.1796395783615;
        Fri, 04 Dec 2026 06:49:43 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm5269471f8f.14.2026.12.04.06.49.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:49:42 -0800 (PST)
Message-ID: <ad365131-0660-4c54-9523-482f314ee4f9@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 16:49:41 +0200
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
Subject: Re: [PATCH v4 13/14] media: qcom: camss: vfe-680: Report the address
 of the current frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-13-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-13-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfXxI5Ryh22FNB8
 JUyfU/0sTZzZ/iSLe1Rks7vIYNSWCDLxF1YNgCmG5O0+uVmEIPSHUTrlWMtcKCIcEr+0ULyIMIG
 xOGkCqn8r58687DuPC4B+fQmISEzS3znPlzob2AvVYVuW/k94TlfYTz6OSveknZN1FzTWZODPJ8
 u08VpizQ9BU9slfEy7wZUxpzgmJ/2le/umj9wFax2gULcQO1QQc+M8mrb9QumGy2FSLBmziI3p8
 h4yehVmZl9QLS2x2LEPhvBm/4j1lDlVBWig7yctrpAZV5jTk+jX9hox27ajNgwiXgt8+zHvSmye
 0n99VzguF5r7xTx4feYyhWLjKlKHBdlXO23El7PXKoupsylmM0r1jp7efiq7XpaWyIdm45rk3Nq
 xHS0vzzDFIolgPPyEAVAv0s+zb3Wsq0WOIXJonJAQ22FSCbw/dAOjCPfcb2/M89e5ghsmJpkpfP
 udZ1v2/2QcGtoJ0MI3w==
X-Proofpoint-ORIG-GUID: oqage3eSFuLn4kAKwhc9ElYrkji2buvV
X-Proofpoint-GUID: oqage3eSFuLn4kAKwhc9ElYrkji2buvV
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12d309 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=jOkT29Pq_N8NIV_uLm0A:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfXzRGKFhYnvBpu
 /PPt0JW74dZruS0IR9SPyS97RchR5kMGmeNXvfPWz9rfQh+5NE4AZW+lSezC2+LffA8frKUsvGk
 spjr91mJOPqA9sNmxUzM3NmG79okEWc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040058



On 12/3/2026 6:53 PM, Loic Poulain wrote:
> VFE680 write masters report the start address of the frame they are
> writing in their address status block. Implement the operation reading
> it.
> 
> The block was described as a single register, with the wrong offset for
> the lite variant, whose write client has one more register before it.
> Nothing used it, replace it with an indexed form.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-680.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c b/drivers/media/platform/qcom/camss/camss-vfe-680.c
> index 99036e7c1e763a07c077e4ce024f3da2575a95e2..984621c1ac5e9083fc1a0581faafbd5772f5e5d0 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-680.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-680.c
> @@ -54,7 +54,10 @@
>  #define VFE_BUS_MMU_PREFETCH_CFG(vfe, c)	((vfe_is_lite(vfe) ? 0x460 : 0xe60) + (c) * 0x100)
>  #define		VFE_BUS_MMU_PREFETCH_CFG_EN	BIT(0)
>  #define VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, c)	((vfe_is_lite(vfe) ? 0x464 : 0xe64) + (c) * 0x100)
> -#define VFE_BUS_ADDR_STATUS0(vfe, c)		((vfe_is_lite(vfe) ? 0x470 : 0xe70) + (c) * 0x100)
> +/* The lite write client block has one more register before this one */
> +#define VFE_BUS_ADDR_STATUS(vfe, c, k)		((vfe_is_lite(vfe) ? 0x474 : 0xe70) + \
> +						 (k) * 4 + (c) * 0x100)
> +#define		ADDR_STATUS_CURR_FRAME	3
>  
>  /*
>   * TODO: differentiate the port id based on requested type of RDI, BHIST etc
> @@ -152,6 +155,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 rdi, u32 addr,
>  	writel(addr, vfe->base + VFE_BUS_IMAGE_ADDR(vfe, wm));
>  }
>  
> +/* The address the write master reports for the frame it is filling */
> +static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
> +{
> +	u8 wm = RDI_WM(rdi);
> +
> +	return readl_relaxed(vfe->base +
> +			     VFE_BUS_ADDR_STATUS(vfe, wm, ADDR_STATUS_CURR_FRAME));
> +}
> +
>  static void vfe_wm_start(struct vfe_device *vfe, u8 rdi, struct vfe_line *line)
>  {
>  	struct v4l2_pix_format_mplane *pix =
> @@ -238,6 +250,7 @@ const struct vfe_hw_ops vfe_ops_680 = {
>  	.vfe_wm_start = vfe_wm_start,
>  	.vfe_wm_stop = vfe_wm_stop,
>  	.vfe_buf_done = vfe_buf_done,
> +	.vfe_wm_curr_addr = vfe_wm_curr_addr,
>  	.vfe_wm_update = vfe_wm_update,
>  	.reg_update = vfe_reg_update,
>  	.reg_update_clear = vfe_reg_update_clear,


Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

