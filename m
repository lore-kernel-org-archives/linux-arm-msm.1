Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676479;
	b=2BlseyunZxs0ftBBZDJhU40iRCTDfSJK3sqjKqVeY2Thv4b4QIsovdJwJaBe5XWvQO7Z
	 r4vDsZP4R6IYqME6WQmmhDKCJIqKRo2XMWUZs8KOgkPgTjmK455zA0GAxZt2jjd2mWuSA
	 qYJ3FLh6jokAimjIbmlOpA7HgiXzHr09TlyUJA06XrRAVg1bkGm6uAXgAbKDWZi6h5IkB
	 AuFZ8n9cHFl3ZZCpgEVFJoQ+JIgoMSxyUlJPD3uSY1vCYMt/YT4auc/3YWSjRHPWyYppr
	 470uRtlF85X9dtCjWbiPk3eGW1b7sznrHp2s7nMynB94RaFR9EffDo78F5rcoV5n2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jg77eeyX6x431M+iQOfMFXyxWA4C/dOMeRG3JCkz9yg=;
	b=WXPatd8AkCI8j4s3D9ucR45CMxaN+5DCe+h363vy3kBvb331e7gXWM0u1rLV8JN6qDoo
	 lcW6PNXIRnLGw15xPAPs4T75zGx4moKkAWPL3lOrtmYzLoA0amRTMdI3AiYLWGEItpOGk
	 GLOqNMF4iqUcdrPmw2WK/CP+2j2rXPBlmd1/6MKzMjA4vO7mu6MJbx4BJ5IMiuSUnAFIR
	 lTJ1klOeLtjc0tpuM26FsinHqUNZN31mRgQnGz51qXoZAG4Flo4LU6sG05Eik9RceGfQi
	 9rXdEPHjc86tHSoG5o0oEDAY45pYsNL5y9vUK1MKKew31TckR0nDvPmIITy9SyqvjiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EiZe+1dn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjXfNFgQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E34606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 20:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E34606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EiZe+1dn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjXfNFgQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVemi1289869
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 20:47:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jg77eeyX6x431M+iQOfMFXyx
	WA4C/dOMeRG3JCkz9yg=; b=EiZe+1dnYRDr5dq1U2y7+YhR5VhgTYKfj3NrDtIO
	wvJj004xx+F/w5VfOeAXZH3Mur4281RdboKiF+ubjIpE6oW6osHegMb6A321uDM2
	jd2Xk80P+AG2HBcuczoxsrG13zIEhnxJG0I8DYqYOhQCbdZ/IjvvYsAY8g2i/01O
	T9uXJFY5hmKuklYcEY6ctoGG16L5NeyGecI7+rcFZh7VNMuOqQrqOTYFbwpAmNJf
	JivAlFof7tthb2rZqKvnrHINI5zjFT6ZA4umfFtb1vxtxRxoTUBYV4XvQ+EETuq9
	W3BDrN77ESR9IMIYftdsPxD0F47VVh58HNKPG1W1dWrL/w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8jww1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 20:47:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso190591eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796676477; x=1797281277; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jg77eeyX6x431M+iQOfMFXyxWA4C/dOMeRG3JCkz9yg=;
        b=OjXfNFgQTSqgv1Sm8SjAgKt3IBx4LQ8s7eD/SoLDxZQnDRsrvkwMc16GZZh8w/6VM2
         vYWdhXWc/CCTkp0dkoP2NJ0mCPMtXIw+F7ICHZSnzQtCIgL5YbTk2q6VlQMUDYFm8wAg
         fKN7QQPZheTOBG4BH5XZfdrbKbkorg7zJbuaC0CVymkwJlaG1gRK4ICqKZEDT5VrrSYz
         zVTmZEuKzRfu1B0RtMbXQ9YH03XkjsMOnNtKNgQtvW8YojRpd+QJ4zKKtdKW+zt+OyB/
         Y8SYWKEm8jBEz692/8Q+SzII5D4U4k8Yw5+YT9ZnesvT8sbRpr91WcmCJTp+zz1dF+JP
         6a6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676477; x=1797281277;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jg77eeyX6x431M+iQOfMFXyxWA4C/dOMeRG3JCkz9yg=;
        b=pS8KJ8JpsriWZ9W9FE2j62JPhI8DLtEukV6POK+0E668KAevrisHNtnzoiy3LK+oh5
         jfIUdCbZEbQ9/c4WuhalpQfS3v0m5XyrN0a5DJ9CLTi/ah5Zn0EqtwTqJ5MwE/vetIAu
         WBUP1y0R57JJNdY90Fx3+3j6QDMuAXsZU3jrEAMJEbtO4ikzXkTJuh+f5Vtt9bUuvnt4
         Sb5WnE3FNrxHxey0Y7WzG321Pv+RCWbUzTBU8z9M8p1ZnSLvAPZbCqCnzODJFqHBxEcc
         eZNW5PnIzJ3tYtXQeYMHqSu5B7hhzYKXLlr2SvWpug9+Mo3u4oE1IvEAB9Jttksu5hWl
         6KMw==
X-Forwarded-Encrypted: i=1; AL+hErF84fRZ/BCHdMG5ujIbpiPcr9h+MgldKnGsbdtJ8xVnOKpBv4GFRtIl27vX6fCH9xGJJmH4n8vSd8AyzBp7@vger.kernel.org
X-Gm-Message-State: AB4q+uFS5UK724wDAvBJUz03PeJnbSxi7098oi4jg5vnS2EVF1RH8NgL
	cVbNf7aQzquzOn8svG3FiXlOecqDDNi4dNlhUnruPV9NF8dnWJzMvS7mVhQs8w+VzNdnPBt+1Oy
	2vWnCBUSnjAuZiF3996t7BdJDO/e79CtT3s5TQtp4X8Y6uQ+dRf0LzLhPa3W2r7orCMNtDtkmG/
	no
X-Gm-Gg: AZFdTZd7UR+y/HT7dRDYVy4NoHyAmRZTiSQpxGorONJgxsroAxY5HdX8qRDSacZ68Ro
	R18Hp591BinhYKjsRAoiLFHRHpXqdVOrWkkQhAIEvzmcjkDApdCpnpe5IMTxksjard3jznjB6JN
	H7TO85Jqe5EAngRfUozcxw2dn4XhhalxZ9f8C7obPg3PI+INdYTA5O5a/UC/Ka5hAsAZzP0LBNb
	UggnTUoWAboMd/UmNRc9cpxu5T99wDf5VkB7nSGbf6pU4STordU1rSsQWDEoC5KbscU3yUGzXRS
	vFdAD6wo6cA84uW4d0J6nOYIO457flp86FM6Q7u1O/b3yyWxyK3ynMSe8uKM9Qp99DmFvVvCcAD
	4lpork94+g/f8OTf1GIRPkDBwJaDe4SrnSfqB4scpAF0jWHoFbgB925Zv/B2THN72a6LwAYoBpA
	R82TQsc0lcXw==
X-Received: by 2002:a05:693c:8801:20b0:389:9468:48c9 with SMTP id 5a478bee46e88-38994684a16mr5003949eec.0.1796676477316;
        Mon, 07 Dec 2026 12:47:57 -0800 (PST)
X-Received: by 2002:a05:693c:8801:20b0:389:9468:48c9 with SMTP id 5a478bee46e88-38994684a16mr5003910eec.0.1796676476723;
        Mon, 07 Dec 2026 12:47:56 -0800 (PST)
Received: from 20e739389ce0 (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm48722579eec.11.2026.12.07.12.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:47:56 -0800 (PST)
Date: Mon, 7 Dec 2026 20:47:53 +0000
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com,
        abelvesa@kernel.org, yongxing.mou@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, sibi.sankar@oss.qualcomm.com,
        rajendra.nayak@oss.qualcomm.com
Subject: Re: [PATCH] phy: qcom: edp: Fix missing lane drive level programming
 on Glymur
Message-ID: <axcbeXW08DzlBto0@20e739389ce0>
References: <20261109090449.410840-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261109090449.410840-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX2enmkMdYDfUJ
 aQmpBb4pTEsokslo9X2uQqzCHTxbuVPDs0tJgJL1Xzmd/uAcJl7gGrc8I7WnmUtWJ0OZTEp7PQt
 EjgNog1W/8AfogskZnnU7kyvJM3WI4s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX+8HK2hEut4Pb
 wWOgzboYfjfMyF97lx/iEzYgz273qvkm2Al/Lht5R1yAUxqqMwP9yARMtT+0g+GE2EGshJCVRz3
 ASC9C8732JwTDfBvrr3VRyqHiCOyuS9FhqpnCwoSDCSmX2WnG/yfXOVmprSQ+pNe09f1zYsY+Uj
 qXpGUgv3W4kHkhNSug7fJZU1NNxwtbErKb243+pTpLs/lctvtBUEAW/K2WGFt9+Ecg1gWLjF9JM
 AEiCr0yPiVy2DyUCXikcpbq1uSDlJGBDhAYsQtPBTclURQVNsi8BnnaRlQxaO2Njx5JOzUVrH3S
 RkI5EaBVmMP8WhGCk3WqoMyIrmmFx5yz4ojo9oYcfCppdRS32zWYrHAfZPzsTIPOJ5m4v3AuEBN
 YsMiYcCTf37oiABIjjkfIBZpvDd2LrIx5SntwvzoZpuIn4UeFMc4Zjjq8o3YByppRXhynPuI4oR
 VJ0+Va2ZiKkNShV9C/g==
X-Proofpoint-GUID: T3vyv69J9vSjS84sOPJUuT5xFANdQU8s
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b171b7e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UXZdZcmk9QWyImDsjNAA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: T3vyv69J9vSjS84sOPJUuT5xFANdQU8s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070072

On Mon, Nov 09, 2026 at 01:04:49AM -0800, Gopikrishna Garmidi wrote:
> Besides the per-TX TX_DRV_LVL, the Glymur eDP PHY has LN0_DRV_LVL and
> LN1_DRV_LVL registers in its PCS block. The driver never programs them,
> so they stay at their reset value of 0.
> 
> This goes unnoticed at HBR and below, but at HBR2 link training
> completes and the sink then reports a high symbol error count on three
> of the four lanes, leaving the panel blank.
> 
> Initialize both registers as documented in the programming guide and
> update them together with TX_DRV_LVL whenever the voltage swing changes.
> 
> Tested on the Microsoft Surface Laptop 8th Edition 13.8" with 4-lane
> HBR2.
> 

I treated this as review feedback on the eDP PHY series and incorporated
the changes there - no need to queue fixes on yet-to-be-merged patches.

> Fixes: add66a6673bc ("phy: qcom: edp: Add Glymur platform support")
> Assisted-by: LLM
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
> This depends on the Glymur eDP PHY programming sequence series:
> https://lore.kernel.org/linux-arm-msm/20260622-glymur-edp-phy-v1-0-814b45089ac9@oss.qualcomm.com/
> ---
>  drivers/phy/qualcomm/phy-qcom-edp.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
> index c5d1fa0ae6cb..ca17fd3b3c57 100644
> --- a/drivers/phy/qualcomm/phy-qcom-edp.c
> +++ b/drivers/phy/qualcomm/phy-qcom-edp.c
> @@ -48,6 +48,8 @@
>  #define DP_PHY_LFPS_CYC                         0x00d8
>  #define DP_PHY_AUXLESS_SETUP_CYC                0x00dc
>  #define DP_PHY_AUXLESS_SILENCE_CYC              0x00e0
> +#define DP_PHY_LN0_DRV_LVL                      0x00e4
> +#define DP_PHY_LN1_DRV_LVL                      0x00e8
>  #define DP_PHY_LDO_CFG                          0x00f0
>  
>  #define DP_PHY_STATUS                           0x00e0
> @@ -112,6 +114,7 @@ struct phy_ver_ops {
>  
>  struct qcom_edp_phy_cfg {
>  	bool is_edp;
> +	bool has_ln_drv_lvl;
>  	const u8 *aux_cfg;
>  	const u8 *vco_div_cfg;
>  	const struct qcom_edp_swing_pre_emph_cfg *dp_swing_pre_emph_cfg;
> @@ -464,6 +467,11 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
>  	writel(swing, edp->tx1 + TXn_TX_DRV_LVL);
>  	writel(emph, edp->tx1 + TXn_TX_EMP_POST1_LVL);
>  
> +	if (edp->cfg->has_ln_drv_lvl) {
> +		writel(swing, edp->edp + DP_PHY_LN0_DRV_LVL);
> +		writel(swing, edp->edp + DP_PHY_LN1_DRV_LVL);
> +	}

I find no evidence that we should still program TXn_TX_DRV_LVL, so I
made this if/else.


You can find v2 here:
https://lore.kernel.org/linux-arm-msm/20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com/

Thanks,
Bjorn

> +
>  	return 0;
>  }
>  
> @@ -620,6 +628,8 @@ static int qcom_edp_configure_pcs_v8(const struct qcom_edp *edp)
>  
>  	writel(edp->is_edp ? 0x03 : 0x00, edp->edp + DP_PHY_LDO_CFG);
>  	writel(0x0f, edp->edp + DP_PHY_CFG_1);
> +	writel(0x12, edp->edp + DP_PHY_LN0_DRV_LVL);
> +	writel(0x12, edp->edp + DP_PHY_LN1_DRV_LVL);
>  	writel(0x00, edp->edp + DP_PHY_AUXLESS_CFG1);
>  	writel(auxless_setup_cyc, edp->edp + DP_PHY_AUXLESS_SETUP_CYC);
>  	writel(auxless_silence_cyc, edp->edp + DP_PHY_AUXLESS_SILENCE_CYC);
> @@ -1377,6 +1387,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v8 = {
>  };
>  
>  static struct qcom_edp_phy_cfg glymur_phy_cfg = {
> +	.has_ln_drv_lvl = true,
>  	.aux_cfg = edp_phy_aux_cfg_v8,
>  	.vco_div_cfg = edp_phy_vco_div_cfg_v8,
>  	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
> -- 
> 2.34.1
> 
