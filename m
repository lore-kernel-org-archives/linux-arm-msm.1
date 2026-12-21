Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879654;
	b=Dj54oGZ+IeloFyWxiJEOt7J2Vis5TR8K0cvzUo0keDScsjLz/Q8GMY8XsqIOiU6gJUe9
	 KZCCDoPpdzfJJtfv8TGg3iavIqypEod12fAHlu/wXi6lNhqlfRWMFViybR8e1r2rf+kTN
	 PbAWSSAZjdJB7UIpyBfHqEoUP2q+IK1MnNI0cIyKdIWdOKcHIYIrzNhpPSabPwTw6Pm2f
	 Pvz9KMrCD0jbRDTZ+hBv21Bfdd0BFP6vM3/cGm5hpqGXq4aaLnKmVZ3zomD5Qb6zU0wnx
	 4fxc8oLr6Rpmszr3GlE57nVoFWAXUiiOPMrqN0E/4pQmZl2gqbhV9EmsKB0aElsi3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9WK05X7bK3QdaDOy8z0jBXoHjNEXLVyARnBjCoq+zQE=;
	b=FnzO2AeAJ5wQhMk04/i9M2enIS1capBIURSk1fBmu3GrRkUxmW56JJHOW9NoYKwz3Rfh
	 UTposAN/hOYJveKLKH1+i4fOpBKWHcSQ1ZSUsJaG/ZikNsM8wFzI0vwC5hK/6LtDQnsgQ
	 FiNuTMGnofhQeFZV7Ij+wnDbQH7Ux8Vs8ebXp9r6sYMtA1E6zGHGWTo0PjGgOYBgZPn0I
	 NbmurPeUhlF74mZ6oGOqaaDOKrXbM2qoaFMpuDUVj0a912Vt9D6edjHPiXVoGOWkIB9MN
	 maEb4al2aQSTfNxBhRN/Q/w4QPtmj7Z3FbFSN+ZqXyZBpQxYUhgsH4GLT/kMiishBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yqy65yrQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlZ8TgD2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F01608A22E
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F01608A22E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yqy65yrQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlZ8TgD2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQfL13996526
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:00:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9WK05X7bK3QdaDOy8z0jBXoHjNEXLVyARnBjCoq+zQE=; b=Yqy65yrQpJZLI5t3
	6jsb1g5a+p58gzqNjv83b3RA+teDYZVZR5+uUGDtfZTNSDU84ZUkn00KtonLZncV
	lBK03ogqht95NHZJmVrgQndoADmlPVdjPMdpXDYTcekjrU97veMnMP1wr/gKQa77
	bzyH+0yJ5ZKMMHmybGLM2UC37j/4hi0KgPvjlRyS6P5Bs7d1hZrxOaFh6hBNDTCW
	zqcm09FqSitKKdeAOvEdLl63TIa0oJBrmNwmiHy6F9yPb0aBxBpxld2FeuZWVKcG
	J0pM5jBhG20yitLZQiBKJdAbkYzh4SgojUPORKMJ/KMVYHtkTcmJu4tbH0QaN+4e
	actPuA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyhp8q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:00:52 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7607efe98so1134225ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797879651; x=1798484451; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WK05X7bK3QdaDOy8z0jBXoHjNEXLVyARnBjCoq+zQE=;
        b=ZlZ8TgD2JvyS5gPSMFFGCfl0LuEW0tXy9LpTdUGRAj8Lv2Mpg9SBvW0paQTCUtZ/8b
         z4xDfLIGFomMceDPX1i/7WP0igIlx2JGZZrbePjHJF1ZQaSMZWqFn555ARi6JMu0IzVE
         HHNTya2wDxyejv5ZwTjrrPzjDYRl6kU0X8KoJ3vbd14FIOHKs0EWIuGQReODnQwvjSM/
         4vFC6iguq91/mPIN/PZplGslNN9/BzZPPlkHlqqKDj6UAEAbyfcB3Jra34FMCbncLy7q
         frahBUgmSrTOdRuD5vE14ZGWGaVFhbOhY628cD1lGyVGcpBCupUyMVN9amieHShfSfaQ
         lyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879651; x=1798484451;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9WK05X7bK3QdaDOy8z0jBXoHjNEXLVyARnBjCoq+zQE=;
        b=I7mzokZlzt6IEbrB0OxoNiJORMejN8JB+GJ5ad1DxOh/Voh1h6VI3kIT6zMNeMPrw3
         AUHkmIIZW3cg7P1056QCEZNynu8Cet8g9uzEqBhgBDcjZMaIZFI0g3RpiB9BnexhuGRb
         4xg5ggJZ/G4NbIO0oEhrHCriRYhgjL+VJSh91Fs7YdtkgElcRka5dnWhgZXfXj2Vo+3j
         nTd4kF6R9lsv5EpoHM44BFi7Q+QIsm6RzODPAkHKfSltw9fhP11awGpwjjWQC/y96MzX
         GpZHtQCeh+E8aBIHZzf5Xfvbq9d05rJS8zooGzzu/XIteiE3Nw69IZ52au4ednsj1BCS
         BCdA==
X-Gm-Message-State: AB4q+uFuLovKsZMgGt50dTr5tCwNnWmj0wrfbMdLlYa9ISAcK2MQAuoV
	74B9+NzO/8VcCLlvh0AJQGq0W7gw/GYb4/e+TnFIfmC/6N17M9HCH25ucBigjLfqxPSdTIsrhZY
	dv4PZ9WfTdUMj1LN0a6hHhzH8RHKLHJnV5WoZtYZ7z7yjfhBRmFVkDnXyVfu4goHxUK6k
X-Gm-Gg: AZFdTZenBwpNc3HhVwul5f+v9miJl0CyW+ybJfwXW2s08IsI3kYhXI39JIOrYxaBXaW
	vpZjzNMHGKGbuECE9NRH/OKmlA24cjUVqHagZfPwNeYBDKFK+L83vzJq7Ockk5/xxWj46Lbqcve
	ZJ3ox7arIsWJIdplAkRs53l50ncUSXMESMCywnR0x2bLnKEOf3S3eWh43huthSYqhjQ0wUUb+P/
	IrdJ+KHNRrb4j6YoPUMOTZuOYVP/DifMzZOj071WaxfAFsj5z9Ox1OES3/5E/M8BWK2FpOVtpUE
	Sq7tMnb3BbzecDMZ+El7uwWdztQ7Lsf/dGhvOXxd4EMkbTp3OFaRkIaNiFzeYTirW4tFy+uhlmS
	yj8+PHFFbH9/yCHwbUaStBHVQQ5vZeuvDpz6e0ARE6z9WMYtavTR5VQ0jU6t64wQ/Jv1SptSov1
	uGT/3opXvigsu5sb98Wg==
X-Received: by 2002:a17:902:da85:b0:2f7:51e0:7c78 with SMTP id d9443c01a7336-2f751e08145mr22720815ad.33.1797879651359;
        Mon, 21 Dec 2026 11:00:51 -0800 (PST)
X-Received: by 2002:a17:902:da85:b0:2f7:51e0:7c78 with SMTP id d9443c01a7336-2f751e08145mr22720565ad.33.1797879650870;
        Mon, 21 Dec 2026 11:00:50 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm41978945ad.28.2026.12.21.11.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:00:50 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 00:30:41 +0530
Subject: [PATCH v4 1/3] PCI: dwc: Add dw_pcie_unmask_msi() to restore
 chained MSI handlers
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
Message-Id: <20261222-pcie-controller-reset-v4-1-e95dc45e9ea2@oss.qualcomm.com>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
In-Reply-To: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797879643; l=2827;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=J910wPsqVuI25ncHBX2wPTr186E0AiSeTjpjVNq6ORQ=;
 b=kMvVmNnY0sNd902iWLGl4HKRXHLlluWbMJmXJsdkX/6HwTu7tc+UQgBDZ8LSfYDMbv8HebdXp
 FBNCURw2fgLCRbCa36fwHILCj1q3f+R5i2uqH0cpNwP80AJtIbh+HIV
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX9ZiyF6qQ0NdI
 Bx08ET4zdXt7MUDEuqHXTpXeZwKCvIMlUHM16AMQ9yS9g2aqp1AYu/cB7lRTwNrS4fJ2Cnbowxm
 R69fxEX9VPJVpQTwTsKI18N9ze/NX9E=
X-Proofpoint-GUID: YBipcvq7uZADHVOsxwQz04eIerPSbilB
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b297764 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=h6GEKqN0g4UVZIIjWj8A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfXwa/bHKgpZmaD
 /Z3i4ISMhmONk04Ztrpzo8u4HGnGSxzsWzY5kgXOPVCy75nKlfB7MKAZfHtdo1FCQMQz0p0cID5
 YL/UVMy5BmfybGu+OtapBYe5vQBl1PoJlHsgj9XAiidLivig7JQHbJgyi7SilCPLifNw4Y8gA1w
 h2YD5TJfhKBoK9RFPogIk99As+Wj+1EPSiY8gRkTwvSkYeZ1EN8W2P4aC8HMAT+A7h3kPYcfVon
 Jt/54rbjITtbf8Kpv+UGZkOGdBbclNoYxK1gOuI2Qo/EoXpNkAVj1xfEZwp1ub5vyhMeeJ53+tc
 042v/jzJUIpFyBbZ5tjuxaQv9X3OSwXsOLHx9RKd8+DUT/TWv4XGz+GVqf9YaURN4K4xdDbx1n+
 D7SYhglDJiyAdfj4BUDJ5cAGlJBmV5whDpkdhf/dhde64bgjocvUSj33Fw3Tz/6+Y7YXF8nlZ6l
 +2Q90LUCUU5BQZ75cAQ==
X-Proofpoint-ORIG-GUID: YBipcvq7uZADHVOsxwQz04eIerPSbilB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043

dw_pcie_mask_msi() detaches the chained MSI handler(s) from the parent
interrupt line(s), leaving the MSI IRQ domain and downstream mappings
intact. However, there is no counterpart to restore the handlers after
a temporary controller shutdown.

During a controller power cycle, the chained MSI handlers must be
detached to prevent accesses to DBI registers while the controller is
powered off. Once the controller is powered back on, the handlers need
to be restored to resume MSI delivery.

Add dw_pcie_unmask_msi() to restore the chained MSI handlers using
irq_set_chained_handler_and_data().

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 19 +++++++++++++++++++
 drivers/pci/controller/dwc/pcie-designware.h      |  4 ++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 4983cb458520..da13fb3da02e 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -247,6 +247,25 @@ void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
 }
 EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
 
+/**
+ * dw_pcie_unmask_msi - Restore the chained MSI parent interrupt handler(s)
+ * @pp: DWC PCIe RP private data
+ *
+ * Counterpart of dw_pcie_mask_msi(). Re-attach the chained MSI handler(s)
+ * to the parent IRQ line(s).
+ */
+void dw_pcie_unmask_msi(struct dw_pcie_rp *pp)
+{
+	u32 ctrl;
+
+	for (ctrl = 0; ctrl < MAX_MSI_CTRLS; ctrl++) {
+		if (pp->msi_irq[ctrl] > 0)
+			irq_set_chained_handler_and_data(pp->msi_irq[ctrl],
+							 dw_chained_msi_isr, pp);
+	}
+}
+EXPORT_SYMBOL_GPL(dw_pcie_unmask_msi);
+
 void dw_pcie_free_msi(struct dw_pcie_rp *pp)
 {
 	dw_pcie_mask_msi(pp);
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index 677e5423c5e4..da5083ac18f5 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -909,6 +909,7 @@ void dw_pcie_msi_init(struct dw_pcie_rp *pp);
 int dw_pcie_msi_host_init(struct dw_pcie_rp *pp);
 void dw_pcie_free_msi(struct dw_pcie_rp *pp);
 void dw_pcie_mask_msi(struct dw_pcie_rp *pp);
+void dw_pcie_unmask_msi(struct dw_pcie_rp *pp);
 int dw_pcie_setup_rc(struct dw_pcie_rp *pp);
 int dw_pcie_host_init(struct dw_pcie_rp *pp);
 void dw_pcie_host_deinit(struct dw_pcie_rp *pp);
@@ -942,6 +943,9 @@ static inline void dw_pcie_free_msi(struct dw_pcie_rp *pp)
 static inline void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
 { }
 
+static inline void dw_pcie_unmask_msi(struct dw_pcie_rp *pp)
+{ }
+
 static inline int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
 {
 	return 0;

-- 
2.43.0

