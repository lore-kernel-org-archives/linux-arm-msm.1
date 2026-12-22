Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960070;
	b=osiPO6yJKoUV1tlhk8ZYvYXPPUuO30sVrG/xYtaevFGYRFd3pmGi3X3E61m3xCfsd/vV
	 R4CbWxOJmIVB/MdW37gQoZBKOHJSF8OXZ748G0QW3qrFAn1grh8DZWziUOhcJpLRbNuFk
	 aa3ZTTNgENY3G6HdG4XKUl9iJQwyDzXphpnZ5hv55nEGwg7n4ZywSLsgTG6nmFERcgqaA
	 9C9ra3og+xoivp535gn/hCnLimDu98orv8Awz1DCzRUHh1NSbDbezxxf0sj6nErpvSWMu
	 WNJXASOsO0YjCOSc8XQFZko8713TItprMfN83sq24vzoKm25+30Rx+GoBQdIh/DvPDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
	b=P0H9bHRbULFGPufkORzNYA/RClq7gWOFk6kYDAQSH17gE+Sj18O/KLEuRejr+S8UtVdY
	 Ea3+2cS9Y7dmvBJRrX6sCcEdUO8hDocfledyijkXPexyB7hQgKQ+UVdSalszqR96oCsOy
	 hSoVQgk3j2nw6p2ofNb6+SZw63SWrDefnMYts8YJzyt19+tZfBPouRWTWRzO1wuayKL8b
	 hMR+N2JrFkhqzivA7Fe3zFuelTsZLHO0r1oWSDG551zFoGS8viH41Au3M+fd8hAhZr944
	 ZrVIyqyr+I/+wtJOSRh5npb3+MqMh6dIbb1YB2/T/P1Lr9LoIUS2Vt/PgRKw9ZDEQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWiWX+nM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VR+rgJNZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A743D606A695
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A743D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWiWX+nM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VR+rgJNZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH40sl4084776
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:21:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=; b=EWiWX+nMakiZJ9QS
	P4+tjHo4udk8zLdAlGn7OX1HnRIBjBMZsAMdRrN85yAohapIRJWyx8o/agfe97TG
	AtFRnQCV5qjtlSjt/PFVNvDGGhEVCpo7FTX08ov34gdcj0dMy14JkgsdfzzycjM7
	JIK8o2lHkXfMygfjb/yF/T+3ckTEkO7O97LiW5kycCzX3CCqSoSzzYJPtRjWwSLJ
	wCaVWVJ2+CYB6cbvIA8oqstA/xSPG0J6ym/NH8Kkv9ktSaPCbfLjWxB6X6/ARe/M
	J0ER9L5c3qtJx13pPQt377d8/0S3Kk++Rl/C0bQzAtimWvTAzKzifW79T5HRJYFm
	W4nUlg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj29amk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:21:08 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1214119a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960068; x=1798564868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=VR+rgJNZVsX79bbUfI11LE/mezCohpZzjmC1f3spoHn36bognNEOviuAXx9q2Nve/Y
         +DiT1RJygMIwLxXYwz42wLSLnqzkQe1GuZrzqSBTXMkboeSa6KOUCLZF6DyHrV/pLTUv
         uN9wj3XDsYAKxpy+ugN7AX8F6FE7lyGCwQfPQ+8GA/2YrgX8fuxAI3nCXN6qK3gpW0ri
         nW/VPTrBgp+Ne1N8HH7IcRfTwBf67ApJ2jM5QIg4wGS9jrwci7NcmxmboZRtFy/FddJm
         MtarQvMUZKaV4+r1Yy500qpYqFfVGcGL3QNHP7J9E8hIzJnycS6yHD5PIC78rJ7tAFIz
         A8Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960068; x=1798564868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=vpA1YPUKBvpd2nKgPf+OmPpyNwjIxOYZEYfOC8+NQnDdeL8fYJJT+HjHth+YV1Fky5
         1Ab7M6beDafa7kx45FORlUD5TUV5d7mB8HQi91hEtVnNvSmE5C7vBqP3J0bnUCcosJiU
         NkQqhcIi3tfFZEpfLjDV72j+DtoGUJfews7L2QqBIPGWOMkIjeQraD2Tfdwb0O+tNoMX
         gBMvba/8UDMvt8/mSMhZSXCfg2yBZZWQWy3wfaSnJMxa/QzA+TAS469+ebcIHDIAnFde
         FgaEkFtrJsAiNsshhKY7kec/sqTi5QV8S4BdhGniJVNpu97y9wGIS9ZwYfj2PajhQtrQ
         Z4rw==
X-Forwarded-Encrypted: i=1; AL+hErG/pEUqYlBPE+Tuld3C0e26sc7Kx5wrBwDmS/8UQ07JJoigpTAVc+w4y7Xe4QsEHyGCSGx9Zky95V8FaF7E@vger.kernel.org
X-Gm-Message-State: AB4q+uFwsjJcCZ2123uvL+RU6GjjL668FYoTzfVXYsvU5oxBamoDLQTh
	jYEZ2AzbrDT1kV8lsYk15M8RbrBqy9O8oWy0UMDhGHRW0v0rQXoEGLl/bC9P6S31xl1WVbLpPFK
	1tFgEWeIAQ26Bw8/jW43lbTvnrpW+EliUZBZdmzS2Ooe8cEnNNfdczer1vK8fdxWB++Wz
X-Gm-Gg: AZFdTZeKD1j0Uf+L+H4EVP7RobLDHslnm/BhFywYUPyCbd1bcI8VteCbT1+VzEIH6aj
	hk97bl7PnnjCQQ8hZ+AQCVVuVUdGObKLvQuQUTgwkm1bD9SIoBdn8RdcJrPjkGG3vg2DjwmtAA/
	OQwZtS9k3c0yxbPjhzoAczMGr/ge3ZYnF0JXEtYO1/s3HFEV+o2JRyNZxJDAgi8gEnTWNyt3X8t
	pFXJH6jkq7p72QwmXmZB11xo+yqf579xBlVumElrfmKLEdH/8Ie19w0EbNL/nxUHH6Zx6VtChJD
	1JPkl1rWzvGS0VoGg6tYcsaCfUnZd0EMl+zCkIMGytc9CNYML/4B+7/TLYi/5TFfEu9dhQsNDPr
	NqGMiTG3RYteKvShIfexyM8cgrD9AVDg07/fmoOUBufbYUJulf9ighG2oYzFgg4wpkDm1zd5zfy
	a+PWqtlmO84gyFQg==
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872345a91.54.1797960067660;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872311a91.54.1797960067016;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:06 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:49 +0530
Subject: [PATCH RFC net-next v2 03/11] net: pcs: xpcs: separate platform
 data from device identity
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-3-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2125;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ezvSNGbK5oVVKlDsFCBkCR9VkFIj0YPQZ/pArX7EMUs=;
 b=qjyD97E0nCqssaz66qHpbqs0GQG+0qqo6zsKNflFjdRT+lsUJs/u8riZWQkUwq+AZVAbchfql
 EUteK/kMpxUBA5DBays21S23nVTtz/eM+/uncQqnevn8C2QxJznea6A
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX0a/Xl/ieZDuW
 yQfmK6xHZvS/onxMrhAAUg0xjbBqxhbKSYnJKpjEZdUbTinpLr3uktz+h3Zv6v37TEAq6dWNU1Q
 okfSMKGWtESZ4wQvWIMeiLuQoQbzg1c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX1dAks5mQR8jh
 v+kPkz5J4eykWz/lklSjV09os30Xr0xOPHOcoqPvu1/8kV/o7XLlyAvuGlExHgkVNlb8/b07p2B
 VCix+KsmtBQNeuzMj4/0WWoxzrdo9Nl+kW+7s2nerfLb7O2RNilJN+1HM5UeZMLRCt7HG27FXBB
 TsZsXc7bNvJawlwaBr0G5Rso3fkgv4IW/JjiPLAPRz/1cCoGPyViD6t0KjAtqxDNkHPzp7wxZSM
 gZt4XuZyGysrYJm64RX8OR+BBPNhqFvQP4TQho0WUSvMCd29r0KVO2G8mGCWwctjqNWlgqQlncB
 YCIRp7XF1UlXgBad0iWc6m3dFr0cBVDyFMNC/AudSyxvXWCVDNDA018Jy5mPYw85Iky++AzMRrn
 wBjcamGe04wkSOL1eeS1HbpssIonm9kaHTW/DVTsrRaMzBtwON0tEvhUXSw+RFPZcseuZjkcQoj
 5NSSiZoUpHs1kx8/Ebg==
X-Proofpoint-ORIG-GUID: SIot20MghsU44w6hBQLQi-CzdQBVFRjk
X-Proofpoint-GUID: SIot20MghsU44w6hBQLQi-CzdQBVFRjk
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2ab184 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=6CRklW3AbHPCHm2wk4YA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053

Allow platform XPCS drivers to provide platform-specific flags
separately from the PCS and PMA device identity.

The Qualcomm XPCS driver will use this to select Clause 37 USXGMII
instead of the existing Clause 73 implementation.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/pcs/pcs-xpcs.c | 10 ++++++----
 drivers/net/pcs/pcs-xpcs.h | 10 +++++++++-
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index 34307fe689a7..3ecba4c57a9a 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -1597,14 +1597,16 @@ static void xpcs_clear_clks(struct dw_xpcs *xpcs)
 
 static int xpcs_init_id(struct dw_xpcs *xpcs)
 {
-	const struct dw_xpcs_info *info;
+	const struct dw_xpcs_platform_data *pdata;
 
-	info = dev_get_platdata(&xpcs->mdiodev->dev);
-	if (!info) {
+	pdata = dev_get_platdata(&xpcs->mdiodev->dev);
+	if (!pdata) {
 		xpcs->info.pcs = DW_XPCS_ID_NATIVE;
 		xpcs->info.pma = DW_XPCS_PMA_ID_NATIVE;
+		xpcs->flags = 0;
 	} else {
-		xpcs->info = *info;
+		xpcs->info = pdata->info;
+		xpcs->flags = pdata->flags;
 	}
 
 	return xpcs_identify(xpcs);
diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
index 929fa238445e..bd99de569833 100644
--- a/drivers/net/pcs/pcs-xpcs.h
+++ b/drivers/net/pcs/pcs-xpcs.h
@@ -94,8 +94,15 @@
 #define DW_VR_MII_DIG_CTRL2_TX_POL_INV		BIT(4)
 #define DW_VR_MII_DIG_CTRL2_RX_POL_INV		BIT(0)
 
+struct dw_xpcs_platform_data {
+	struct dw_xpcs_info info;
+	unsigned long flags;
+};
+
 #define DW_XPCS_INFO_DECLARE(_name, _pcs, _pma)				\
-	static const struct dw_xpcs_info _name = { .pcs = _pcs, .pma = _pma }
+	static const struct dw_xpcs_platform_data _name = {		\
+		.info = { .pcs = _pcs, .pma = _pma },			\
+	}
 
 struct dw_xpcs_desc;
 
@@ -107,6 +114,7 @@ enum dw_xpcs_clock {
 
 struct dw_xpcs {
 	struct dw_xpcs_info info;
+	unsigned long flags;
 	const struct dw_xpcs_desc *desc;
 	struct mdio_device *mdiodev;
 	struct clk_bulk_data clks[DW_XPCS_NUM_CLKS];

-- 
2.34.1

