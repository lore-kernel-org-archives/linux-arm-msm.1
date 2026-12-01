Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101605;
	b=EBvD2sKSyN9wFhqBqC652KG5/bt/0StEMzORABTm0XVMSl6wLMrbP3ZUe7Upw+9wZMTD
	 t/CmD9uG2vCMphirhNl5yjZ6qbGDsBfkAYlLxST5ShoUMl7USd1CjsbtMDgDxDHDsPO/L
	 yQIrC7LJ6C1evF1SzVcgg43pmwE14qxcnZZYVkPpwo2As1b31Vy9+JzdZfmlW/ELe0caV
	 lcQMO+SUIuU3Z1j4t9rshOreFeZ5je3g18rQKM3ibzRi6Xz+gbsnah57EvkxoGTpGHsPz
	 LzyDOzuFfTRVxMIk5xiXqB7xkzUIXSTIMizKyal4on6TNfMW/JHyr3V0BoNtF0qfo+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101605;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j15KlJhYLVnYJMuQlSTlaBjsEDvGesMcb7E0lkTWdnA=;
	b=hGJT/ldL+vGE02RrKOv0Y80K1xQEiTRdlQZna6hbCDgRQjbKNdlTd9/KbNn7l19I0nED
	 K12Qi/foNcuPTVcFKz8k0iQ8dnqLGh3HKbf6SssKsgfMDuraeqFCd46TAkz3aMJQLTzk1
	 2e0ECmXobUTD0rMi2lOS7LjznOSsy9zejUq0/lnLBU2TaYg7OykBmBi4jaJOmUY2Vxwhj
	 DtC+eyaov5BCczd8EPRvhT38UNCYyxeQZrX/AmhYgUecdZ29vzGPoK/oza3MOthd0nlqE
	 lz3ygmwLmhGtxiDbzNyy/pYeDKkdE+Uprm/5TgelnEFsVvuo519RkJl+Kg00Y5nxN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9NcH1WU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKjwJTJX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A2E606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 05:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A2E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9NcH1WU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKjwJTJX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L8FP4081866
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 05:06:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j15KlJhYLVnYJMuQlSTlaBjsEDvGesMcb7E0lkTWdnA=; b=W9NcH1WUw6hPfm3h
	yU1G2LVd/oYnOgHfWU5xgB9AG2mQueKqnkjfPWTMzvl/y3pHiSGqcUqQiLiUEaC8
	V1+8wScMnFqm2Rw8ZN0WH4cIaIbo9n9bm8zdUhJWxRauONNmhxAZfnzVpCwRaY0+
	XJzm91rAIzAS2qUIoDOQJZgSJTUE45Sgcm9LCYljq+a6Lyq6EY7ECqJCeavoJq2k
	K3Hju0U4U77wZu55OpGOVIb5uLJNuW/7MawcknSpF4cjz528BMhGWxS88nL4npJj
	vDdamwyF6OM1CHukWRSQYD2aB/OytueYhTxSWKoQ4CatbzXkIxfU8csSpXudGQLA
	crxk8g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793m49e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:06:44 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fc6a0083so9676739a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796101603; x=1796706403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j15KlJhYLVnYJMuQlSTlaBjsEDvGesMcb7E0lkTWdnA=;
        b=QKjwJTJXJ7xqDjOCCkPXWEoPFP0qZqDXWVaMfNfQRJScwBdWVFC/evIu+Z/ybKhx9Z
         r8ZjcEF4eRy7BJpsxrb5cg/aa2ZW1WJn4YDQzAsKfirgVrbNuxn0aRxjwpZc0DQj+7Lx
         HqbwN66ON/yrt2ZR2DT7BiuuT9tK/J2GJjmZ4Wou6v/GWRSMY+FGWHJr3d1PrjS1Ho71
         oJLn4SU/iDIfz8CySEdLKAp27OPVWDsgFdb1MjdLbbw5nAihe3IgIOynnYgJbTb7gBx+
         edLVXkQzyWdjZRL5snBaIIw6rI3JfADm3EhPKboCLTy+q5CP2AK1SD6qRNdj7JtCr52y
         p6xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796101603; x=1796706403;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j15KlJhYLVnYJMuQlSTlaBjsEDvGesMcb7E0lkTWdnA=;
        b=DH/oE8esnZJWWIjeZbw8laYRgEXmam5iDfrS7z3ophdv3x1fKdqVAsx1rv0nSbmHAK
         pTgvyt8IW8lLK16p6A3Ttu2g3qiZwrFXfd7j6FqjLR5Ev3A1XajZ5PDfezeoy6Aj5KuN
         SJXv82p+jojqaDuFr6r+/783Ua+Ds3MZxkxAiloheaO7AOJb1qQHmei2JG9OZAbDTrKm
         qfX14KlcvoojQ9P849QgidBUnJsLoPA4sG9a3/1il5UwwG9uBR4HXE2J5tIa/YoJ0vGB
         1s+b6TTv0JBc7V/kzoZeyiJ6yymqUdaaVGAbmu28zKICxqjroMi+NVif15EHBFNfSqFw
         KNrQ==
X-Gm-Message-State: APuU4Z+UhrpJrfCAs8PyzlTP/VKvkek2Sz/Sjh8YPvIV9deb2W8uc0WR
	Oo1M1bpdwGDiwiwQlj79MEFTzoBLYCUEA3505TtdbvrBx9JGNxwUO5pg709MgEqy8J91vGO31y0
	WbWl0gzMKldtCMFHJLT3ZyUGDsOGeK5zAEieEAM5WlpTauOht5r2oaWOmwvQxBLgxlILG
X-Gm-Gg: AZFdTZdY9ItR3F/cZhcOcNpc2NlgmD2rTGC2vlO6IqEvTNsMEXJCin9SP3pUGxU28vA
	emPGNjn+Mmua5MCVsRsvvxfa6/OgHI3tfby8EvDEko9sFmencT1ZTcmk36plERQWr8wEfgDeHSf
	Xv7IdFwnAWLOBmvYbmPllSzjhqajHEXGEgg7BR0pK24kmFrkH6d0iuymhPCa9LkBu84KtjVlki5
	enF4crymrCsbErzeRhWuk9X2tbjnnhCVyaTIYwQoWUvdps0rOiCnIIDvVaymhR77qS5QWQaiYku
	3NlewerGF4WLt9Cz1UYoO3rCU+p/5eQnvrXbN/c0NGfSuWEyYu95SjDBFOS8qT6CMtWb8d8JHSx
	NfM81T0L28uIXe6tvr63OzadNsxbq6jD0Bl2yPr9YLdHOkx+TYK798dw6YPbE/IUcLoOI//ri0T
	Fp8qg=
X-Received: by 2002:a17:90b:3810:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b41c9cf6famr33696774a91.27.1796101602952;
        Mon, 30 Nov 2026 21:06:42 -0800 (PST)
X-Received: by 2002:a17:90b:3810:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b41c9cf6famr33696748a91.27.1796101602360;
        Mon, 30 Nov 2026 21:06:42 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm27716701a91.2.2026.11.30.21.06.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:06:41 -0800 (PST)
Message-ID: <67ee24a7-c39a-425c-85f0-4a2adec83eeb@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:36:38 +0530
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
Subject: Re: [PATCH 1/4] crypto: qce - Bound AEAD input DMA to the programmed
 segment
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        Wenjia Zhang <wenjz@qti.qualcomm.com>
References: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
 <20261201-codex-qce-dma-bounds-upstream-20261201-v1-1-c15d01b45bce@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-1-c15d01b45bce@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX2HarxczlzK69
 W6ZvHrC9dEcD7NhsMKbAPrFZNtAVumhVnq3fNsFSTB8/1wkgt9juYIMP7KFMVaDdlpO7z1sMgaH
 8c1x0hpEuymmFp1VxMZlnzW3/+neyuY=
X-Proofpoint-ORIG-GUID: V3k-LBvOtkSGlyP5VXdHpdGvRAXMO0rw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX8FOKpyZ3wb+g
 zeXT/ZN5naGX4o7JueNLyKxrUYihm0R+DH6hiDkXmWdxGYZW1wgHrJUDTIVroKM/njq+cgMc4d1
 Jjg36a6ZZCQc3TmG7voS4vt6e/fsCNBZ17kGYmqUxrH1gW/kscR9YG6cAo/gniNw4R0jXlbs5xU
 lX1/gBALH3QNMPPC3Wcyf2pyuk6yV7tohMgF66DQ/EwZoK/+Y612e3jNO5sXDnVAsHSoc+gh+Ko
 yi+nnM7yuPPSwrAww8a1SmWejVoSOC7et/Mlcmykz8fo70fIj1PrGjbIqP3o8N2y3bMvo9KzjZD
 5Lln9tGro+/MOFZjlid3OQp5QMZwGYyWnSIzTcX7eV+O2IXTnN6aXi5q/DVm686K2xBUofCfeLf
 dLf61S+6H9w0YLikK8Kq5D/4dVgA+/U74/8jMh+/GM32wE912d2rirSwVu90hemfpiEsUWDq6s8
 Aq/53AhY4PWP/H2xV5g==
X-Proofpoint-GUID: V3k-LBvOtkSGlyP5VXdHpdGvRAXMO0rw
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e55e4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=J_GMnFMhFVqKdFKspk8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010020

On 01-12-2026 08:24, Wenjia Zhang wrote:
> From: Wenjia Zhang <wenjz@qti.qualcomm.com>

Please check below.

> 
> An AEAD source scatterlist can contain bytes beyond the input segment,
> such as space reserved for an output authentication tag.
> sg_nents_for_len() counts the entries covering a length but does not
> shorten the final entry. Mapping the original list can therefore pass
> those trailing bytes to BAM, exceeding the programmed crypto segment and
> causing transfer errors or timeouts.
> 
> Build a bounded source table for separately mapped input lists,
> referencing the original pages and limiting the final entry to the
> required length. Validate the total mapped input length against the
> configured segment. Include the authentication tag for CCM decryption,
> where hardware consumes it, but exclude it for authenc decryption, where
> software verifies it.
> 
> Handle the zero return from dma_map_sg() as a mapping failure and
> release the allocated scatterlist tables on completion and preparation
> or submission errors.
> 
> Signed-off-by: Wenjia Zhang <wenjz@qti.qualcomm.com>

Please fix your S-o-b/From email address for all the submissions.
No submissions should be from qti email.

Did you run full selftests and userspace kcapi_convenience test both?

> ---
>  drivers/crypto/qce/aead.c | 117 +++++++++++++++++++++++++++++++---------------
>  1 file changed, 79 insertions(+), 38 deletions(-)
> 
> diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
> index 2065c46162c217484016021bbe3ee2f2db082e65..793913b33da6fc01f96a1e7612807f5e5d413439 100644
> --- a/drivers/crypto/qce/aead.c
> +++ b/drivers/crypto/qce/aead.c
> @@ -48,18 +48,8 @@ static void qce_aead_done(void *data)
>  
>  	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
>  
> -	if (IS_CCM(rctx->flags)) {
> -		if (req->assoclen) {
> -			sg_free_table(&rctx->src_tbl);
> -			if (diff_dst)
> -				sg_free_table(&rctx->dst_tbl);
> -		} else {
> -			if (!(IS_DECRYPT(rctx->flags) && !diff_dst))
> -				sg_free_table(&rctx->dst_tbl);
> -		}
> -	} else {
> -		sg_free_table(&rctx->dst_tbl);
> -	}
> +	sg_free_table(&rctx->src_tbl);
> +	sg_free_table(&rctx->dst_tbl);
>  
>  	error = qce_check_status(qce, &status);
>  	if (error < 0 && (error != -EBADMSG))
> @@ -291,11 +281,40 @@ qce_aead_ccm_prepare_buf_assoclen(struct aead_request *req)
>  	return ret;
>  }
>  
> +static int qce_aead_prepare_src_buf(struct aead_request *req,
> +				    unsigned int len)
> +{
> +	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
> +	struct scatterlist *sg;
> +	gfp_t gfp;
> +	int ret;
> +
> +	rctx->src_nents = sg_nents_for_len(req->src, len);
> +	if (rctx->src_nents < 0)
> +		return rctx->src_nents;
> +
> +	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
> +		GFP_KERNEL : GFP_ATOMIC;
> +	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
> +	if (ret)
> +		return ret;
> +
> +	/* The last entry may include tag space or unrelated trailing bytes. */
> +	sg = qce_sgtable_add(&rctx->src_tbl, req->src, len);
> +	if (IS_ERR(sg)) {
> +		ret = PTR_ERR(sg);
> +		sg_free_table(&rctx->src_tbl);
> +		return ret;
> +	}
> +	sg_mark_end(sg);
> +	rctx->src_sg = rctx->src_tbl.sgl;
> +
> +	return 0;
> +}
> +
>  static int qce_aead_prepare_buf(struct aead_request *req)
>  {
>  	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
> -	struct qce_alg_template *tmpl = to_aead_tmpl(crypto_aead_reqtfm(req));
> -	struct qce_device *qce = tmpl->qce;
>  	struct scatterlist *sg;
>  	bool diff_dst = (req->src != req->dst) ? true : false;
>  	unsigned int totallen;
> @@ -305,17 +324,11 @@ static int qce_aead_prepare_buf(struct aead_request *req)
>  	sg = qce_aead_prepare_dst_buf(req);
>  	if (IS_ERR(sg))
>  		return PTR_ERR(sg);
> -	if (diff_dst) {
> -		rctx->src_nents = sg_nents_for_len(req->src, totallen);
> -		if (rctx->src_nents < 0) {
> -			dev_err(qce->dev, "Invalid numbers of src SG.\n");
> -			return -EINVAL;
> -		}
> -		rctx->src_sg = req->src;
> -	} else {
> -		rctx->src_nents = rctx->dst_nents - 1;
> -		rctx->src_sg = rctx->dst_sg;
> -	}
> +	if (diff_dst)
> +		return qce_aead_prepare_src_buf(req, totallen);
> +
> +	rctx->src_nents = rctx->dst_nents - 1;
> +	rctx->src_sg = rctx->dst_sg;
>  	return 0;
>  }
>  
> @@ -327,6 +340,7 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
>  	struct scatterlist *sg;
>  	bool diff_dst = (req->src != req->dst) ? true : false;
>  	unsigned int cryptlen;
> +	int ret;
>  
>  	if (rctx->assoclen)
>  		return qce_aead_ccm_prepare_buf_assoclen(req);
> @@ -336,8 +350,9 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
>  
>  	cryptlen = rctx->cryptlen + ctx->authsize;
>  	if (diff_dst) {
> -		rctx->src_nents = sg_nents_for_len(req->src, cryptlen);
> -		rctx->src_sg = req->src;
> +		ret = qce_aead_prepare_src_buf(req, cryptlen);
> +		if (ret)
> +			return ret;
>  		sg = qce_aead_prepare_dst_buf(req);
>  		if (IS_ERR(sg))
>  			return PTR_ERR(sg);
> @@ -397,6 +412,30 @@ static int qce_aead_create_ccm_nonce(struct qce_aead_reqctx *rctx, struct qce_ae
>  	return 0;
>  }
>  
> +static int qce_aead_check_input(struct aead_request *req, int mapped_nents)
> +{
> +	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
> +	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
> +	struct scatterlist *sg;
> +	u64 dma_len = 0;
> +	unsigned int expected = rctx->cryptlen + rctx->assoclen;
> +	int nents, i, ret;
> +
> +	/* CCM decrypt consumes the tag; authenc verifies it in software. */
> +	if (IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags))
> +		expected += ctx->authsize;
> +
> +	nents = sg_nents_for_len(req->src, req->assoclen + req->cryptlen);
> +	if (nents < 0)
> +		return nents;
> +	for_each_sg(rctx->src_sg, sg, mapped_nents, i)
> +		dma_len += sg_dma_len(sg);
> +
> +	ret = dma_len == expected ? 0 : -EINVAL;
> +
> +	return ret;
> +}
> +
>  static int
>  qce_aead_async_req_handle(struct crypto_async_request *async_req)
>  {
> @@ -410,6 +449,9 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
>  	bool diff_dst;
>  	int dst_nents, src_nents, ret;
>  
> +	rctx->src_tbl.sgl = NULL;
> +	rctx->dst_tbl.sgl = NULL;
> +
>  	if (IS_CCM_RFC4309(rctx->flags)) {
>  		memset(rctx->ccm_rfc4309_iv, 0, QCE_MAX_IV_SIZE);
>  		rctx->ccm_rfc4309_iv[0] = 3;
> @@ -441,7 +483,7 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
>  		ret = qce_aead_prepare_buf(req);
>  
>  	if (ret)
> -		return ret;
> +		goto error_free;
>  	dst_nents = dma_map_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
>  	if (!dst_nents) {
>  		ret = -EIO;
> @@ -450,8 +492,8 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
>  
>  	if (diff_dst) {
>  		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
> -		if (src_nents < 0) {
> -			ret = src_nents;
> +		if (!src_nents) {
> +			ret = -EIO;
>  			goto error_unmap_dst;
>  		}
>  	} else {
> @@ -461,6 +503,10 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
>  			src_nents = dst_nents - 1;
>  	}
>  
> +	ret = qce_aead_check_input(req, src_nents);
> +	if (ret)
> +		goto error_unmap_src;
> +
>  	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
>  			       qce_aead_done, async_req);
>  	if (ret)
> @@ -478,17 +524,12 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
>  	qce_dma_terminate_all(&qce->dma);
>  error_unmap_src:
>  	if (diff_dst)
> -		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
> +		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
>  error_unmap_dst:
>  	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
>  error_free:
> -	if (IS_CCM(rctx->flags) && rctx->assoclen) {
> -		sg_free_table(&rctx->src_tbl);
> -		if (diff_dst)
> -			sg_free_table(&rctx->dst_tbl);
> -	} else {
> -		sg_free_table(&rctx->dst_tbl);
> -	}
> +	sg_free_table(&rctx->src_tbl);
> +	sg_free_table(&rctx->dst_tbl);
>  	return ret;
>  }
>  
> 

-- 
Regards
Kuldeep

