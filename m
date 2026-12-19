Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646609;
	b=MFFrbeDvgo8pF+8nbaLzNmyeUQy3wjUyprfcPrF2iRNyJcSPJcApAWK4C2Fio9osfb4A
	 mwZPUVRRR+HnNDZEJG/xg+DuPr4O8bIbjdvZd3upJEYV1olnHQzcGpUvhMOOlynNPNt5+
	 WcNWC6HW5ErGfdsutmV7gPd+TzmNNHlVYGrL86+Lp/gn4ZhOA8Ng04sLc3DB26xujnng+
	 va6v7jyQsAaYWx5GUnvXmA4bSsHesaTKyuTOOz5ele/sdWJ49uo7/R96vNhiz70LCQhmt
	 DGt/0kPShXo3MW/OB/tLHrqz8sca327bRmM5LMPGx2+KM/C+bd1JgVnAVQBsXzPK9Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646609;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
	b=THgYETPV5skouwcekirr/O1+AlIVJ3YYJi/V3gjVtauNp/Er59h8FHmRNHqQU+XbbD9z
	 BEq7KcHcHoGB1O28KJmilWAyuVXcvhYiBubMS/Yv9i/501GI6iLMskY3Gpop2iJfRBOEB
	 OFhIUtRoqFa7MV2E9Q+Q5pAsTxvnVaqFBghlqw9/EBWD+t7RNTLLET1WNA6RQqf45qgiS
	 WbDAGTGIBCh9NIjNw33uwaDV+bJGzcpPD5n7mo0OBzm9eahEPccAlF6aD8/Gz01roTHXT
	 3WtOO65EJC/5lbkUPLqL7oDQlMY7asiC9KJ6hVtcpiGWV/v0mTtCu44UrNBGVqgnL+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFw2BKVa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0126XD8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7FA606A333
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7FA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFw2BKVa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0126XD8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQmEI862785
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:16:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=; b=oFw2BKVaA4xkh6ik
	kBc/+n8IcMZyUah2+tRuJyZfN8CCYRXRqJF2yL6syaJuacbuuKnZYFVZBIPN5pDU
	7wYUIdqMKPg8pE09xDT1G5pPkXGjcke68UQ8iK30Tfvm4VCvEkiN2wOxMslSf/ty
	w9ppsUKpofFS6eSBvgbkHi5WV3BMLBLB5sqxFdqQ8p8BnkJ4+Ey1h5ZcxDqLcONW
	diB3rKSTnhqn0ciYKJnFVWRbzm6RYiilunKswA87fIteN5oqiOf8rPLJMVWbfAIU
	zbVHXnMZ3LS5Z+pXaSQKtpaLpR/A0RxCR40VACsonq/oAql9E9bC7gV4s9FpwfbV
	sUGkzw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc6xe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:16:48 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so44534955ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 18:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646607; x=1798251407; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
        b=j0126XD8rhgzDWlL52Tf8uvMt1zJ40Jm3wStaGm1ZhbJbrXYZgTwtiOE7FcHUjrUB1
         IDaaPpYeOwKF3162M2kYIRejgUBy3qIrU18x/ybzoB9F2Y69cw+Q8Lk9K93uUMNlAfQd
         RThCAmP1mFCy7SRFBERdDH5VzXOP9sB5qO1HnItiAfAxLHPLW5DJSbdyNfGz+xmb/k2T
         Wc/dl4JNvT57HuDp5ZMF0Ihd8JqYNZRCVD4RngglZasmnyGNlfeJ+fs4fPV2yk1tZr73
         rJ3I7ENa4Ehj0uVdQRPU0qReWVOUynxiqsN9FvslXLS9W9ZZuH0PT67Vvr97588hjqcU
         fNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646607; x=1798251407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
        b=nbRGQYhCpPdnvg56r3uQxvN9yd9qnDcj0SGFbF2/ULv7ZYYr9UY5q9uymnuAJRbKjm
         xCNACY52wJPQXIX5P+bOLBxbfy5LNOFgwdOfQpFdcMzF+lWK+Bpand6hytAMN3lwGwF5
         DorB4tQtrpnxqxpTDIk8ZDYAMOigbiGvhofVrsn6mN0HAVNY4MclmI35jwTIvZl1Dktc
         3hPWqez/4wiYVYn6P4AUcp/rO6sHedgaj2s9SS+c1G1X5KL39aCcEX7JU6CPfN7EpUp2
         6s6FQztW95YbHXGAyjlRgLGoefDebQdYfgXCk3Ad7XVfbGoveqJh9GUbbKQoBTVBlDJB
         q96w==
X-Forwarded-Encrypted: i=1; AL+hErFpZGwcUm6x641EAEBgx9KXNe/bb3aZdYkPU0bfPk1BqKpfgrkx2muPtbHQcJzea7FcL7QopXD6Xr7VtvQZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFwQtbnmSEiWh009lhLXp291qH+t+Q5JYQjOQ7zpIJxetdnSXTa
	1Rl3MdwHoYZpk2qIVqaVSyaKyX59jc5dBN0ZO0ZNQlJ3mucwCAcFRNTsBlWPs/zUcDHT4yl68O5
	RNFx6iVDZLIOJibqnHqyJvlkOZ1CJMIedtGy7siua3P0pV1KWuWQXHk0rm1zQnohfOR43
X-Gm-Gg: AZFdTZePHaYPexEe3xyBpfbWJXewzF2yNeNrCivTtWhbJR6M2hieF6mnMefBlJ8IX7c
	I5+j9KbMog6rihl8LgedK8L5BW65ogLcBZbVJvEUx2Nqiw3vLOgXMQNCmhoR/ruFI0KxWigMhb+
	zIauBb/6UKDjziR4RhOBMFBY6w5CkkRUl3eKioHwSecrZDWJ7aq+GuHNefVwZJ75nTUsOCXtQ3G
	B2z6uompHoK1DWlZtLYGomgr/PmhvXwkOWrJDnsEzca4fqBSwhCE5NLd8bsl//wTHpcHoD7jME4
	WkldKRDmUKVWxVW2bU9GSrt7mybl4Sc7N6lpXx5YwG3tavXiajjWe3W+ikilh3P4GhaRhlDAnS0
	CRzFhwp1/CIKt+XL2zpABqhX2j+M/pWC+KNBSlGVXbnnzccEKBiC06fybZgH3y1oNRax7S/e0ub
	UU9KFtkKj/86zgJrMg4Pc=
X-Received: by 2002:a17:902:e949:b0:2f5:5c2d:e77 with SMTP id d9443c01a7336-2f590ee1f76mr1867465ad.50.1797646606806;
        Fri, 18 Dec 2026 18:16:46 -0800 (PST)
X-Received: by 2002:a17:902:e949:b0:2f5:5c2d:e77 with SMTP id d9443c01a7336-2f590ee1f76mr1867115ad.50.1797646606316;
        Fri, 18 Dec 2026 18:16:46 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:45 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:00 +0530
Subject: [PATCH v7 4/8] PCI: Add pci_lnkctl2_bus_speed() to convert
 lnkctl2speed to pci_bus_speed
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
Message-Id: <20261219-bwscale-v7-4-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1839;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=25GbCplTz9tc2HAlbt/7mgNTKr8qY3rqT5e2xyJ33Bc=;
 b=+c0KgqDbYPLs1Dy8PjyQn0hmeJgYvxFIbwzu0tXUGZxJR1Na7qgAGHoC5gD35B2RtJTkykemk
 pVwPQijxGeeDusCucvhrYV8FpvTRtpcQHrYj/rF1pHubS8pjvR2Abq2
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: bwi68AyhXEE4bSHFXOCOvEE3tcJnpfx9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXwAu8SugwgIdB
 nwCwD9wic0FB9qk5YuES6VhcVXMXfbW/pVWcRL+K0LqDF4/gq+SV7u1CE0QWd+25NLq0UAzQltK
 OAs7HfxxQxlQlOl7F94wzSQAzkElVwU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX+Ybex1n/myow
 PrSHgNnMtmLD4qf45qe14bvUCcexoQLaqsre+pLYjEByCByrN9O/yR4epqxR0iFHh3J9MJAjPLj
 CZFC1i/KqoRwox6NpsKM19pCHzdQhCOFX0ebRfwVLDiZIFCLI8gHL9AQsOk8s7D69ZHa3MSBJ4y
 epU/MK8h8vjxYj6zLe0RnsZq+fqx0bH4dr8RJ1g7el7UZrYVJHS3v5UeGId88MN/24kfSdhZbFY
 rjT9fJTSUi+GzAlDlEjmzgJNvlsv9UwNfhHHfPYEHu6rkiSW+v0iwGenRziKkvCtapywa4SRmaX
 Q8hlP0I6TGZbd80qAUSSkAV0Ip+/YERY+HgM2rmol93w/Rp9zs3DevPC6ZM9/sdp7R4CWwbIOfl
 ghrBg9oV6k2qQi/G0kHhlwmqe8nDTqNXIteFb9/JPIsahndqXnTD85MC3hJD2J3nLsDqX0oV9sx
 i4XM/ozudz0OHbWeV8A==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25e910 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=SiO9x_8Vkc_sJv-tJvMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: bwi68AyhXEE4bSHFXOCOvEE3tcJnpfx9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190008

Add a exported function to convert lnkctl2speed to enum pci_bus_speed,
so that other kernel drivers can use it.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pci.c   | 16 ++++++++++++++++
 include/linux/pci.h |  1 +
 2 files changed, 17 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..06eb350b150c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -6056,6 +6056,22 @@ int pcie_link_bandwidth_mbps(struct pci_dev *pdev)
 }
 EXPORT_SYMBOL(pcie_link_bandwidth_mbps);
 
+/**
+ * pci_lnkctl2_bus_speed - convert Link Control 2 TLS to pci_bus_speed
+ * @speed: Target Link Speed (TLS) value from the Link Control 2 register
+ *         (1 for 2.5 GT/s up to 6 for 64 GT/s)
+ *
+ * Convert the Target Link Speed (TLS) field value from the Link Control 2
+ * register to the corresponding enum pci_bus_speed.
+ *
+ * Return: pci_bus_speed corresponding to the TLS value
+ */
+enum pci_bus_speed pci_lnkctl2_bus_speed(u32 speed)
+{
+	return pcie_link_speed[speed];
+}
+EXPORT_SYMBOL(pci_lnkctl2_bus_speed);
+
 /**
  * pcie_bandwidth_available - determine minimum link settings of a PCIe
  *			      device and its bandwidth limitation
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 491f869ae581..07ea2ae07951 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1741,6 +1741,7 @@ int pci_cfg_space_size(struct pci_dev *dev);
 unsigned char pci_bus_max_busnr(struct pci_bus *bus);
 resource_size_t pcibios_window_alignment(struct pci_bus *bus,
 					 unsigned long type);
+enum pci_bus_speed pci_lnkctl2_bus_speed(u32 speed);
 
 #define PCI_VGA_STATE_CHANGE_BRIDGE (1 << 0)
 #define PCI_VGA_STATE_CHANGE_DECODES (1 << 1)

-- 
2.34.1

