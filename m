Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391168;
	b=QcE0TUEoGvuhFl3yQNcwNhULOVERnXsr87sfUVcB3+nF27gtn240FNvfsapHVCBWVWod
	 RazM5FbOwKVbu3VAfUZ3VZEd6SeDITMjELbcJcWeJGclKqUMvnaAoN8XOS+rzrC4FDMZ2
	 SluDF8B5N+TQhQq1nKB9Gxl5EgRyskg/0XcqfoRj7BNzbnRnwFxLVmjYrYtKoifs1GBWr
	 cyMvbuLqO/C/UfhsahKq0Ee3n1CZe2nWBl8SRXXIvsM5tpNOPWEIQauMShpPJ6bkNtelq
	 ArfZjCTngyrQGRCaKo1Un9BNR/dd7iTXAjkln2HocsU4i6nM4G+m4Htb1paMQ+5v5Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=;
	b=d0Nk4x6C/6pEU9Of5Ic3w6Cuus4Tbh6khLBuQztDq7rzwe/CQIlypkr9wu3N7rBWoduk
	 AyJutK8SMYwDL6hAddjQ+lPz8JA80cLL3QHuEtqB0RYbgbY0dRwpC8Nr2pQsAOaKnRGN7
	 UXYJ0X7Vx1vDsjUw9RbgIxFievh4fr5RToFkVBPkHrPRBOlFiKyLnpr9d0lmMxop9G8+c
	 GCaOSi1XqZdcebHK62x67LKB4Im7pHPqLPDuQsq13xE2+cBhKk2uh/E3qvDfz7BP3HI2c
	 Kf9woaknyFEfdDGZWCn6x4eEQdschduh7PHkyqflvWpU9+Xpv+EbpORjAjAkPgQRejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENkwGQnU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iveo9VAa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F76606A332
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 13:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F76606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENkwGQnU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iveo9VAa
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BHsXp3128441
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 13:32:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=; b=ENkwGQnU1E1XP+b1
	eA7MHPwiS44UgZdXKI0zuNvGILqtcJoX38nNHeYuQ2/5uL0BUIhBwMUmaMcAOmLb
	kxnCkku4nYOBAyMbm70b+57yPLkg3RTuLl8jUEdgnkw43qzEGKmWkpNt4gKpYwcK
	hTMytc4X1dTZuuzzijjKEyEshjEtEenBwqNpTKJ1BEcEG1xQtxXQwOIOtfqCIhsB
	WdcKioyPLth34jCuQDBhw0kiKqWmr3BKp+F8ANtDqD9LNkhmJGQ9sS/BWm+b5Zfd
	5okNXeLeVnWk93X++KZPhP9o7FNy04/vda56tiLtkXz5/xTTp/Jauoi4CdyC6dEO
	ASju6Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uhe41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 13:32:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f20addba1so141230585a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796391166; x=1796995966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=;
        b=Iveo9VAaGVJ4DEODVYKw8wP07pQZY8BRxOykN4kszyLJkvLHhchbfSenJzJsNbchRX
         54KQrz3RCn+YNbJ1vwXgD3/wTtuWNfWjV6VC28uzLBsZeQkJM/raHs3xVQLSl57abp6B
         8kT5QsPXCdkxw09oIC8vC8p5SiV2dJPXROjjQkSr9Gk//YdnRUN6yqrvJhCLeEk46qnD
         l7DdJAZ82w2LTEk28Ib61ZosdoZS42flHYpc/sew6wnq5F1NxG8+h7eDycZDcOsazP0m
         +RS28ii+Owsg0EVSKvDlWLUG8hxISYcJ4N9XIyiTIcK0+5LzKXolvissCysimAN9o0Kv
         QVZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391166; x=1796995966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=;
        b=2zd7I0Z43B0euNDLatBk5RJyWcF9fLE+lX/r8MTS6pP2PGrtR7JYi/roZCsdx3vGTT
         2zMQtEbKQW39V/47rhFKA5nKR5HdoSs6VGXK90SAfVz3iwCIiVWOrLm5YSdBA0lKr9Rc
         em9r+s7+EjS2KWH6QlHgaiGV9ERz0KSdkLkf+AcMhOJ2TR8/PtwYoGUmigBLaZukaDUN
         cwoDnms7ckqahAWiiepIvGT8J0oCZwQfq4y9LICaCByrrV07sVlyuZscnaAXxGsP/YMA
         XqVMFNLC8o1/DuzKds3Wykk9KFR+UMvXDn4A2sXcALDhGdFzvG/png4QtTuetlOZhxAv
         nWiQ==
X-Forwarded-Encrypted: i=1; AL+hErEoSn+DHkGbpigBRXdt69T1tkc8WQrzuaHGCV0pjBMgaJpL0ZZIYCvC/g6+EwSj4L23XZBizPjLZ7yY05qq@vger.kernel.org
X-Gm-Message-State: APuU4Z8IAMNMEdR/i67lsOQNbyYJsFnq00GCub0Ng7xri6ZRtt+iPGFe
	smiphff8TXI9KSXQ4Te4tC+71TcerIPqUq2ZtqkcQrCu2/To/zvD10r2meUygIff7xX9PaA7GN/
	29Z0KmAl4p5M4dGLn3/G4liM2aPYHdMwr6IxNqk43KvtETHeEsf54iXRRGBlHlMcX1s3O
X-Gm-Gg: AZFdTZcMu8v3Lw/A/veDxGnRPjDF2cEvy2cCZRn9f+O6K68SPLuWmbdKwXzga16m0kx
	Jln27HiBkljVKLj0ZGjSNaqvbuouZ4UPb3DYMRNGe3GhckaJT2HHhtmJ/v+vIr0jC8UiO+L2CgX
	VtpDqA2Gs5xjkX7eN3ej/MiTaaJSKo9X5Vr3593/zI7RUtWHjL4upBo51exFHK9zJStENTpHW50
	3pwgELUJJUteYnvd2OnMhkU4aGIhwvTBsjvU09iMCrx2dLfhCjrnnQRRMUrC72Vf6wMqHxQLNOW
	yKAWbqcY+PNJUmgfkZPrd8MxEeQEViL1V3woQmj+2B2QbyCVm+sAE4FtccsXhA5oZuiuVmGZMn6
	HT6iwa2i2xvD880RDV4GJKMrtG2JA6knBXTZ0QBz/ctpcFGJ/0CBA9prydPyZyCLoeAwLrSoke6
	rYrmxPm2Q1zkA=
X-Received: by 2002:a05:620a:2790:b0:939:6dea:4f1b with SMTP id af79cd13be357-94a827ff790mr278401585a.49.1796391165753;
        Fri, 04 Dec 2026 05:32:45 -0800 (PST)
X-Received: by 2002:a05:620a:2790:b0:939:6dea:4f1b with SMTP id af79cd13be357-94a827ff790mr278393685a.49.1796391165025;
        Fri, 04 Dec 2026 05:32:45 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm149357315e9.1.2026.12.04.05.32.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:32:44 -0800 (PST)
Message-ID: <04775a31-ac86-43e2-9f9f-47e17714135b@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 15:32:43 +0200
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
Subject: Re: [PATCH v4 12/14] media: qcom: camss: vfe-gen3: Report the address
 of the current frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-12-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-12-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aymer_fgnmSmi3Acu0i-SqyIpRNzvmlI
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12c0fe cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=IJKxicu0WWPHBlGDJogA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MyBTYWx0ZWRfXw3mzm52FcmKK
 Eh4Z6ClQsowi33clBO+vL5W/e7fuqqAZRMw4XdNN5+1yeYmDJ7k2OWr3SlmEuK6tUiniF1v13bg
 Cvms7tYNjAusapVG263lxSHRNwl/GFCCwBGX0ve3U5VrWWkGT33+UmUbLqjDOcl04QVO8Spx19c
 z/SC6kBBWhsrxlSMa7o8mah8h5lyvLc7VOL7lwOyZgKO9ERwGrFTaqC0YzfH7Ufvv13R3wclEmj
 OjutUbfW5/QFkdHfJXSEI1NwQYeHNc7KaCRbav9CMwCAXmVu15uZ8chPr9yrj2Lk6dZoqciuhkB
 czlzjXbtyAjgxFzFoI+mmtq5v9QmwMf9KvNuykQZAnz2cfbudjF8+uuYCcHlyzzjmJ7a42g500s
 Lmj+Imimfn4FXm3c2q7Dih/tA2Qk55WlfQBBN4a7srNScz6LNCncyx/nBXkPnE1qtlX2QAMRmaT
 ++ixgkNmPFWC3NJIjKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MyBTYWx0ZWRfX3Vfm7sxd02hA
 44HC4W0coDQaZ6DNhhXK1+belticj3f7WI/mazJH1axOomLkL2bNDV1g8SCEq6dA0UZ4ynCx02o
 BII0t1SAjs6UvLMjZmShiaKG5ZQvzhM=
X-Proofpoint-GUID: aymer_fgnmSmi3Acu0i-SqyIpRNzvmlI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040053

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> Titan gen3 write masters report the start address of the frame they are
> writing in their address status block. Implement the operation reading
> it.
> 
> Extract the shift the write master expects on an address while here, so
> the readback can undo it.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 36 +++++++++++++++++++---
>  1 file changed, 32 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
> index 22579617def78457d057e5ba413ae481843a18ad..34e4af8cf471703653afdc6d5ae33150c27011fa 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
> @@ -70,6 +70,16 @@
>  #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x260 + (n) * 0x100)
>  #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x264 + (n) * 0x100)
>  
> +/*
> + * What the write master reports about the addresses it is using:
> + * 0: Start of the frame it finished last, written at buf done
> + * 1: Same for the frame header
> + * 2: How many addresses are still queued up in hardware
> + * 3: Start of the frame it is writing, written when that frame starts
> + */
> +#define VFE_BUS_WM_ADDR_STATUS(n, k)	(BUS_REG_BASE + 0x270 + (k) * 4 + (n) * 0x100)
> +#define		ADDR_STATUS_CURR_FRAME		3
> +
>  static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
>  {
>  	struct v4l2_pix_format_mplane *pix =
> @@ -118,20 +128,37 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
>  	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
>  }
>  
> +/* How the write master wants a buffer address presented to it */
> +static u32 vfe_wm_addr(struct vfe_device *vfe, u32 addr)
> +{
> +	return IS_VFE_690(vfe) ? addr : addr >> 8;
> +}
> +
>  static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
>  			  struct vfe_line *line)
>  {
>  	wm = RDI_WM(wm);
>  
> -	if (IS_VFE_690(vfe))
> -		writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
> -	else
> -		writel((addr >> 8), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
> +	writel(vfe_wm_addr(vfe, addr), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
>  
>  	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n",
>  		wm, addr);
>  }
>  
> +/* The address the write master reports for the frame it is filling */
> +static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
> +{
> +	u32 addr;
> +
> +	wm = RDI_WM(wm);
> +
> +	addr = readl_relaxed(vfe->base +
> +			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
> +
> +	/* Inverse of vfe_wm_addr(), so a programmed address reads back as is */
> +	return IS_VFE_690(vfe) ? addr : addr << 8;
> +}
> +
>  static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
>  {
>  	int port_id = line_id;
> @@ -189,5 +216,6 @@ const struct vfe_hw_ops vfe_ops_gen3 = {
>  	.vfe_wm_start = vfe_wm_start,
>  	.vfe_wm_stop = vfe_wm_stop,
>  	.vfe_buf_done = vfe_buf_done,
> +	.vfe_wm_curr_addr = vfe_wm_curr_addr,
>  	.vfe_wm_update = vfe_wm_update,
>  };

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

