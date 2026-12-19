Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644159;
	b=GZjHersGadd2AoVDWXAbJGSiRE1+DwW3IkAzo7eIY6AYmONzhkFlPOIRKNwS5PXK/gID
	 ZNnLBfG0sgS19hI5ENv/q0C+Hzfe4LPnDIVcQlfqo6x1sqTH890pNWlVfKH8PTyUcQ7V3
	 0qQ5Qi0vMAGmYkq4xiXwnDWosm7cvB/mTUSnYii0ZqDe+b7oOmZd7SqcQepvHNQv7XCTf
	 xqMDETJ7P5zn7owLWeGjfluZenO5LJ7j/eWW8r4exrPk574QGzUrv6RTI+Q4TRKzKK/mS
	 JK88I9pp5PjM3vvoXLTzlYpSrSOHdSUsBuFKEl1ivbcMzPn3su5/yku+ZcTH2E5IHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
	b=KGU9NK4Ndzg8pRtFQnpGCvyYbNOH4ekm/uFmS3tRpROO+yB4ggh622pwwu0Ju96pyIwW
	 02yNSlvA/VUzAGdZ0XlHppXHcAxGiW9a6hgI8nihTgW7X8g0Hw62YXEXThTtWgkytOgRe
	 IAmhM87ClK0zb9jubuR5xIg1R3111XYK9AKMH4FvU7tKVwDeWMjUSE6887GaP5HYW5FVR
	 zgBJwo6tcPEP1/+1hK7V6twTaH4D4G0RC/CqtpEk9SJfiUvr8NXtJVMLN10B9yxNoT9ZT
	 uh4b5iIHbP/4nakxbgXL5BMqA67LnLYmBtUnCLKg4hdB83RwH6YglD0yB7qGkt93i9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbjoDmq8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zpqyw3Lv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C10606A333
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C10606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbjoDmq8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zpqyw3Lv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRH2S638007
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=; b=ZbjoDmq85C/Tofzd
	04++1h4fT5mNkiksA49e9+/2exrpJB3EBDGdmNT2kxLKRwTIufsi8REbqWpumWnJ
	JGMeaeGBv8LOse0bJToPmDpIYBAXtdIVTufguzLIxgPzGPghJKzvJEKY+JZ11h6m
	GFiNnw/r8K6cqqS1F/nqYAHipYUC9UkYbkPVIzDSLUgCLOkXOKUU/qbnSZe0qsN9
	fEwJzLXpBVsloHSgytj2IaC+WxI9kLTVw05B9e+HgJqwO1Md3M9J56e7eedau6X+
	fqN4JhXdU3no2ZvvF5ltqtiNThpu/DZrjGQsWOFTFpJK6Bkq/Y3k8xjYDoYbmCSX
	4g678g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryk75k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd66551e02cso3349951a12.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644157; x=1798248957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=Zpqyw3Lv23DY7QlvQKEmUYFu5UdOClvXdYBwXbCuxNKTg03t6AWeX4ihZ0+cPDpmlF
         v0kEN8ovGoq7e15iUFAZ/S9/kbTkAL8mpxd/PE3LgjYcIxdYajOCsqiLKa5r4lr/ftiQ
         0BsA8rJj2GHHM4UZ63gQrsfqhQGY2j6yVOqrQ5VljFCvXMWQUs4OdFdAijwtVN5qtohD
         mq+/7DCq8OJPi0Ck2KByYpQzg+dAH61vfdUqAGTuzJg9UTEM9O6JTeJUWi3LDjMVCXWO
         5wvXYMXqb8fM5Nm0D39293KA5od3jNagriTNxf80CxS6kOvw4Q9nMoBhAqIEdFz2x7pH
         K2Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644157; x=1798248957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=XQSrmfscylyLjB1OnMFfGhdKhWRwRM1S+7eQ8cmkwnz5/a+5xkPSIK2X/c8NOzNbc0
         MMvpcbsUE7B0TkW3ZFes1BIl/QbinMPyCteaL5SCmLK0rUdrzPgYpmhIHFyctmTG4Q6i
         K7EKAqi4NUXAEmDehV0s7Pp0ngoQkH5csKUmDl0XHg5Wc7mXDYJsoHcWWNqRLYl6nqTo
         25nzta97BynTc8odFj+NQ9suEdHP1//deINqlsWWnxsYA4u9ixjmh9jo850grg2c7Xgk
         kezWPu4ydP7uk8DbSUX+vbjXLxmyjUjFwu18zwEgbBtF1CulqjcZrGtN07VD1MS7CJt7
         FpYw==
X-Forwarded-Encrypted: i=1; AL+hErGGF/WXxapcaQVuv6QEC3Yk+aH9LXesvkgRaOvmhLfWxSebAuB62jRwWexIUVUbCoMnxro7gNBy7nhk3r+P@vger.kernel.org
X-Gm-Message-State: AB4q+uFgGMMWML6BuxrArr/Uki5wvy+3NeIQMjl2kaQyL0QuHML5Vq1k
	m5SJdUhGDzazykrzftnfeW5U+w0no88kBlRj0GM+fM4NFLn55SNNZ6eoiKCDGba038R9rCpKDP5
	aXrcgl5uc7aBN41RfyhBkbORkuROON58s961jrh5GaiwK38Q7Uag6Wh2sEB6xK0cPnXEh
X-Gm-Gg: AZFdTZdXw6R64dsLkd1b/NzbtHHBTi3/Yi8tqfUvnAok4Qfa1My9mXF+2HEeK5Mc4bx
	vaMNdwa/inKC8WA8SdeBniQ9HcGH/RfcN26UuZPUbWRh9jzU/1FRRCTWkxro6dlkkxqnlW9PPYN
	6ozSctY9zERlZEqY+La1OSD8TH0PJtkb/WbuiIfJdoFSW+CggU6YXd7ys+KWurl00fzDVt1Y2GX
	2YVEAZBxouLKpFXsia8hUq4cvvgSrB36RnffI7YjtdYPl6RnQat4vMJXRP6wAIfw+Ug8ra8bbZ5
	N7Ys2dJMyGmMpPZBJ+4e2m+Vwlx5qf6/5hnyuFsXnLLQGy8XTFdYqs1A2e9Xi7CqmH50A7+pwCo
	gEvMqVjcrliUWXkw+0LbBhvdvQ9rE6a2QntW7SqULce8JWvs5JCok7jar0N40YsMhKytnRZT6xv
	kfgafWocsCOfI2Q20X16c=
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159216637.45.1797644156867;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159190637.45.1797644156374;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:46 +0530
Subject: [PATCH v2 10/13] PCI: qcom-ep: Add Nord PCIe Endpoint controller
 support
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
Message-Id: <20261219-nord_ep-v2-10-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2482;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=FC1bd0RED6sswov+4YoWFYELCH3BOFrqCZueWQiENzY=;
 b=1qBousGr9OuaJaGl8f8Bv5QUsMVJekeFXJ67Q0hFc+n79j5psZWQiEQs3zUfqTbzF8nhGPoM2
 8wJQ331mmJEDGenl96OMoknwq7gsnAhzwi3Japa16377EcBOcJ05m+F
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: RDSLMELvw4id7pRzFzttvdmejMCMdmHZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX3yTpMLaFMYur
 XpoQs1l4Ypq8apMceQy8UKW9g3bqVe+vNhNmnzxl266WQH+6JGA6JFAlL1bhS47P+chKd6CIks1
 bMpPApmaOlRhpkG0h9rGkgUWOc1OY1QRdcjbAjzvzYc1Xl60qOavOxCUzZpgQ3Y+mET14z/TC3L
 DbzJpjXmEBA/ukXwHl9bpEbtfykOL/0P7Dtef8qyR64VJ7n8o0t2mVxEnP3Jo/ReDUrIVZMmIbq
 bfydMGO9Po6Ss3mfJ5ah/wFYAUywq/50HOQY8C0FQ6pq2oTPK/Y5l2CgmngHu2DplL6sUOkhh5Y
 b6/WQpTKSuV7YjfDZqw/GnuAs8j9ZdVWCmPJzckHqVKXHdupKAcwxf2Xqi48kEDSYlS6Zf5P4/d
 dch3MP6AChzFHJZSr8aQCGmwFUDVvV69enFRTHogatk/p2h9pvXa7lSiP5DhiwkEB0U39CRKzg/
 uBNPzch3/1QE5bniE9g==
X-Proofpoint-ORIG-GUID: RDSLMELvw4id7pRzFzttvdmejMCMdmHZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX3f3k/A55u6i3
 VWpyTBYpjSa2ZNhJ0CAZCL0aARctyzWdm4YisOGPU/PLKlMchGsI/Dz0KCyAtOcOat4mrfxmy0f
 gHKMzQ7w9MhLkBSUCe5VAV41cyjoeok=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25df7d cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=v3XsYOnbjY9NYLbxQCcA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add support for the PCIe Endpoint controller found on the Nord platform
via the qcom,nord-pcie-ep compatible. It supports HDMA, overrides the
NO_SNOOP attribute and disables the MHI RAM parity check, and is MSI-X
capable.

The Nord HDMA block spaces its per-channel register blocks 4K apart
instead of the dw-edma 256-byte default, so program edma.ch_space_sz
from the SoC config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index a95b86d08be7..2072a959fd62 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -171,6 +171,8 @@ enum qcom_pcie_ep_link_status {
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
  * @epc_features: EPC features to advertise; NULL selects the default set
+ * @ch_space_sz: HDMA per-channel register space size in bytes. 0 selects the
+ *               dw-edma default (256).
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
@@ -178,6 +180,7 @@ struct qcom_pcie_ep_cfg {
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
 	const struct pci_epc_features *epc_features;
+	u32 ch_space_sz;
 };
 
 /**
@@ -914,6 +917,7 @@ static int qcom_pcie_ep_probe(struct platform_device *pdev)
 		pcie_ep->pci.edma.ll_wr_cnt = 8;
 		pcie_ep->pci.edma.ll_rd_cnt = 8;
 		pcie_ep->pci.edma.mf = EDMA_MF_HDMA_NATIVE;
+		pcie_ep->pci.edma.ch_space_sz = pcie_ep->cfg->ch_space_sz;
 	}
 
 	platform_set_drvdata(pdev, pcie_ep);
@@ -995,7 +999,16 @@ static const struct qcom_pcie_ep_cfg cfg_1_34_0_fw_managed = {
 	.firmware_managed = true,
 };
 
+static const struct qcom_pcie_ep_cfg cfg_nord = {
+	.hdma_support = true,
+	.override_no_snoop = true,
+	.disable_mhi_ram_parity_check = true,
+	.epc_features = &qcom_pcie_epc_features_msix,
+	.ch_space_sz = SZ_4K,
+};
+
 static const struct of_device_id qcom_pcie_ep_match[] = {
+	{ .compatible = "qcom,nord-pcie-ep", .data = &cfg_nord},
 	{ .compatible = "qcom,sa8255p-pcie-ep", .data = &cfg_1_34_0_fw_managed},
 	{ .compatible = "qcom,sa8775p-pcie-ep", .data = &cfg_1_34_0},
 	{ .compatible = "qcom,sdx55-pcie-ep", },

-- 
2.34.1

