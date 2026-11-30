Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021855;
	b=F5cg8HiTf/4O3Px1xuBCv4vDnmBMN99TTeWg1Bd77nmGyoHoRwbYX7gDeLNx/cjxCiXC
	 GqX/+7JVWqGAvGAb6NuVuKoQ0+kWiPk5D/GsW3FaOxP11vD4cwCbZabgtlDKa4MLi9vuH
	 MH3tVsGhBLD7CNYUpcTd043RkSsR+5oCsgmNrsCYgyhcwCeRsBjf/GNtuXdvEy+9nhRyt
	 xjFSKdZ3YIIdSoX0H3WEU/Sq5zKFQrFmiDhdzNvYelFp+9KIyZH+kVtpDIq9YYJb8avZH
	 xeT2MuHk27CRTKBhfg2FGmJfC025lcqPIAZst3mfV7DKCpteAZ7Ix3mwtDX/yU7IDeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XavabIvBudVNf+ek95DnfPaf/ljNSxyTkaImWdmDMGg=;
	b=eeQ9Z4spd5NyV7zxT74JDSoyWUxPnxE2kzcM/IybwF/G2Kk6zj3bZJOXrxYcDXudrMwa
	 sQAp9b415W1t3bcsD7RroL8DbhwQ49kOs1nZ8NS02doN8ftk6zoFJf6n0pinllkXV0f9c
	 AGs/KYgdx2rDWtTGcN5xrCyitVjeAxkRnZgp3QdKBuR7j6CLKSgUlLYTipIp6PMuaPuK1
	 InvZ/Gd3DbHkTlAdsO5OcOieov87XQ+KxL6K0hoZwQjdnH49YLziSjAHVYYEVscxUsGT0
	 beXdYPZClL/q/AB9uJ8c2AVH9ok+3ywI01vQPtdA/AYdixVQcUt4V0sYhSTOEUo43IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lREadviQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NgPmQbDE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6917F606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6917F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lREadviQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NgPmQbDE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GE8S2039508
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XavabIvBudVNf+ek95DnfPaf/ljNSxyTkaImWdmDMGg=; b=lREadviQNkJ3ty7Y
	UM9s7piBdp+1pGde3jmjgLTLJ92RkSnEHTKFB0KCp4JSofsT64dschABrq/wnoz9
	U2SP3oSDsphnUh0YQnvO9OWlF9Su4YkM3kgOsz8f/4vRIYBEpCmv4q7OtQAJ1w0X
	PLW3FRaX12GAAM/qr9DWt9K3tix6oSl8gp2ZIREtB6RwdG637VvSsDeA6hihRM5e
	vhp9xUQhR7f5oy6Jj5zTQnzZe1/elHJYmVYYqlbUr+WLyKjvbg4n7jc2W0zKnsI6
	h47ecR1tgUzaGrkyApHNbKwiRtpKDQJKP3ih+HX/+taO8Ul3SOPh0ddLxgBbeEbw
	NqVQ8g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurbfu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so7704139a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021854; x=1796626654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XavabIvBudVNf+ek95DnfPaf/ljNSxyTkaImWdmDMGg=;
        b=NgPmQbDE4jjJKL5Phn6cCZrbw/gGYhYjAKIgPgf9wImlYBh1NQEBVAt/8fmjkDFZOG
         HYLReeWw3eX3ADroaoZMBRnoZ5m8zqpUuYqi1ecop+5bLB/wsWpkQTtxpbmNkLhIB0Dx
         0xC1eebqxUB2eH6V1AHJUmU6eW7CDagmS3oAUoLKbX15BVqLNLROyU7FNgv2Nkz2gbuj
         hfHa9PHM95XGVqctPI6v1jtf8JnBlL1/651kYFoUHCHQAvK6VP8WPPPFNkHGaXAVJRsj
         qxO07fs5vsVPP0uremASVegaShvAJAH4mrBmg3MF0RQou/6lYjAvCldIRPPbbdnl/px5
         3xNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021854; x=1796626654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XavabIvBudVNf+ek95DnfPaf/ljNSxyTkaImWdmDMGg=;
        b=W4zS91wnBZUdV6iC0PlTJ+ktS5gG7kzMM5FxC0E7w9xStzTiLrK0v/IM3yinnoEIY3
         EiANtdMIPNvwFxTH4lyQ2dt6NXuEWOCWB8FZKWvI4aeui+C/x8jyILpPZ4TnsPzEvA6g
         6x9li9Bqjj099KBJs7WbJF1rsWCsdRjx9GDpaJGZmMNVot9Qpkgr90etUiXt1KzC23O3
         r4KK+tSNbNT5XUpgM2gdHuyAyIhNU85s6AU70OJ/FthCeqTO7t/zBQ9G1GQBP+nlApsg
         Q28LADKn1JpyixZOaBoFCLwdj34isnsYc26ZEJ/fdmPvIqGXNNr+41wjdiWzbxuoTZyL
         2Xow==
X-Gm-Message-State: APuU4Z+h6Yan3cTE3mg6DxHRi2OMcx0tL3FGYHxhybeLKClqoNSpZ9gt
	v+2YHFGJONx/aIj/MqXLP7o3amwLtnOtOJRNLiQ1aGRXG9n8EVAEY+d2FqRDeH3Z4GwR1UulrdH
	/BuHVUIhGhs50uM/Kw3g4jUJY04VmHSZRpp5aARAUz7cnuy9nOfRS8+/iiyTHotsfjKa4
X-Gm-Gg: AZFdTZcPDYSrZPOSPAn1mL+6DcRdZRJw53e1rScnoWhCNbOtraMn+ObqIKCViokiVCO
	+JkgxjZZusrfqki3p694yajyCaDONEtDHKO6psLnOqlh9awl6MmGwyotc0swSCUX1shZ82Vp6z1
	Zfd/fmmitoHJQTwuYMBo1IwYjCo3Vwu4ZovIlpqMrxq6xIClk9XWDkavWGWQvJ7pAxmTJ1RtNOi
	ZSFcRC1UyI1rpin5WzvMlFgcZ0OumWiYt8Vk0OWD2em1P7wd++IS5BnmyZK9eqUan/SS7qkH/R/
	2kHsFpyZ3gbElBfCQYAfIZNQExB3xDkwkXP22OSXm4qhnjUI0zE/PEWwAmwhqENF+MH+zUlVVET
	n9vsTr2zmy1CpSYaYCxt4948B/50aX/ujr117ALhXxvtO0HG/DvOmKytwkoVQ3BbT8jSk1CX+Vm
	ebU10/9r+7fa/yKNepY8V2/DqC
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b41cb3e4b9mr25889957a91.58.1796021853801;
        Sun, 29 Nov 2026 22:57:33 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b41cb3e4b9mr25889931a91.58.1796021853302;
        Sun, 29 Nov 2026 22:57:33 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:33 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
        quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
        jordan@cosmicpenguin.net, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, antomani103@gmail.com,
        smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 7/9] drm/msm/a6xx: map the GMU rscc and PDC regions against the GPU device
Date: Mon, 30 Nov 2026 14:55:10 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: QXA9P14S2Tv27dy8bCCRgyqwQr23cUAy
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d1e5e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CZBHCncP-92htA5PghcA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX6ggKVJp78A5e
 T0folhS+8flRL0JrKdhQut0SeZ4/JOONVI6kI61LZKalj9xHhIV8U6HBEhClrXrMMLEwFmQWjpn
 aZu4P59ugNfPVru7Yo96cbcdwZxsNjC3m0O34nVxorCSVZgzH5FIM6O6ONoUoMe0ezIor+xSnya
 //rTSmQhkiX4Pum7NrwknRE3B4bw8h58fFvjf8nxD4RRmn2Dpcq3EoX8Tsnt6zkzqNgnvTTL0jW
 6ZbBzJhVGVcR7wBL6InVFtiPt0rzpFKdeRi7ajsLA4zr6y59NarqGOOPXkAsrI6R46bn2sQf9ub
 NGvhYR7bXlBYM6ocXbLI/XkCgX9sAxFPi+TYpEFeHZb8xCuWPDUV/wn32BejNBC3qi39pUgmFhk
 /6dkZckqc2lDjmy/ek4IoePRKf+0Qj4BrDOUVaRQZ+w3S3fP9Y85S+ccs2h6iHopeMF/lPCwiXf
 fWJD/JLdly4xdc30NYg==
X-Proofpoint-ORIG-GUID: QXA9P14S2Tv27dy8bCCRgyqwQr23cUAy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX9ZGQ5QwkhIXM
 G7IcmEkJCrIWt4Y5C1L9U53q4e1YbAoMa3GSqewxG3pI00cqToHi48cfuhVVMZKyxocWQsg9H6J
 q3ziENrhBaLoGT8wufeNHA0yawhfwLc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

Commit 188db3d7fe66 ("drm/msm/a6xx: Rebase GMU register offsets") maps
the rscc, gmu_pdc and gmu_pdc_seq regions with
devm_platform_ioremap_resource_byname() on the GMU device. That device
has no driver, so its devres are never released and the regions cannot
be requested again on the next bind:

  3d6a000.gmu: error -EBUSY: can't request region for resource
  [mem 0x03d50000-0x03d5ffff]
  msm_dpu ae01000.display-controller: failed to bind 3d00000.gpu (...): -19

For gmu_pdc the failure is silent and the RSC/PDC setup is skipped.

Keep the managed mappings, but attach them to the GPU device. They are
created from the GPU component bind, so component_unbind(), or a failed
bind, releases them through the devres group opened by
component_bind().

Fixes: 188db3d7fe66 ("drm/msm/a6xx: Rebase GMU register offsets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index a1561ca41a5b..e1178053953a 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -684,11 +684,20 @@ static inline void pdc_write(void __iomem *ptr, u32 offset, u32 value)
 	writel(value, ptr + (offset << 2));
 }
 
+static void __iomem *a6xx_gmu_ioremap_byname(struct a6xx_gmu *gmu,
+					     const char *name)
+{
+	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
+	struct platform_device *pdev = to_platform_device(gmu->dev);
+
+	return devm_ioremap_resource(&a6xx_gpu->base.base.pdev->dev,
+		platform_get_resource_byname(pdev, IORESOURCE_MEM, name));
+}
+
 static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	struct platform_device *pdev = to_platform_device(gmu->dev);
 	u32 seqmem0_drv0_reg = REG_A6XX_RSCC_SEQ_MEM_0_DRV0;
 	void __iomem *seqptr = NULL;
 	uint32_t pdc_address_offset;
@@ -699,7 +708,7 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	if (adreno_is_a8xx(adreno_gpu))
 		return;
 
-	pdcptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc");
+	pdcptr = a6xx_gmu_ioremap_byname(gmu, "gmu_pdc");
 	if (IS_ERR(pdcptr))
 		return;
 
@@ -714,7 +723,7 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 		pdc_address_offset = 0x30080;
 
 	if (!pdc_in_aop) {
-		seqptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc_seq");
+		seqptr = a6xx_gmu_ioremap_byname(gmu, "gmu_pdc_seq");
 		if (IS_ERR(seqptr))
 			return;
 	}
@@ -2464,7 +2473,7 @@ int a6xx_gmu_init(struct a6xx_gpu *a6xx_gpu, struct device_node *node)
 
 	if (adreno_is_a650_family(adreno_gpu) ||
 	    adreno_is_a7xx(adreno_gpu)) {
-		gmu->rscc = devm_platform_ioremap_resource_byname(pdev, "rscc");
+		gmu->rscc = a6xx_gmu_ioremap_byname(gmu, "rscc");
 		if (IS_ERR(gmu->rscc)) {
 			ret = -ENODEV;
 			goto err_mmio;

-- 
2.43.0
