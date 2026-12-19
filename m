Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644099;
	b=KXbr4doHLMKCVuToAVX/vuABcni6YPWpNLHsnAhO06w4BUz7+c/UKMoqLNtLl6aSLmWZ
	 Snrgs9+Ez1hmW9zjt+Fv/fXEPltXuHxzCghpKjQLYjeYS8TDwFlmPkfBPiPZSxrMMja7Y
	 Bg00s3ZwyCI10E0KmE7m6yV7gbHyF61aJQslHvYzeMdIZCSUiPQr95ndIqk1l2tXqfqdu
	 UA7zonKuCLWkE5bJd4q2XMwZJ4qiA4DK5XWHInp7IexW2uf8Q7PngBlCOkXwLQa1xLrzG
	 kMGDHeoTTsa9PmtjdpPgqtBYMRBfKuOKmYezRvOs1wD4NbyPNRV8E0KqaVNS+bOYiAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644099;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
	b=JncA9QTsTnvE1nzKVFyxewcZs3yW4wNFQOkz7IhTRMEYWWLG3hqMorUWnGrCwrdda60i
	 pc8ZIbfj4aCc0oXpFoNypC31ofllp9ECZRQ+4o65ObqPM57gE0x7pyEJNLvxVGC6G1fXN
	 MBv7kXOIkb4RvOXL4vhEqYydB76WgFw9BVJMUt6rm/61r+/M2SBiyPxQ8uE1VhEMTZk5K
	 00vJBk4UMTFars20j9RZBR1vdkS/ifCypAyE+r0ZBYirBcGs2tDJBRJq52g/rrJSqZAO7
	 fKj9xTpxLGvDporks1ET34mjZUQqRdrGH0OnEuf5qMtoRUZvK3A/K8Er80BssWY+/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V/toplMB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQi3n15Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94950606A32D
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94950606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/toplMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQi3n15Z
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQsOP862913
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=; b=V/toplMBMsjiwxtY
	JaoO+Ll0ndHCS4MFkQsBjcRMOq9jHMO58MXXHonOH2yWqnaKUB3p9n2W1l54NV5s
	7KK/BVQqld27dcRqtvSBW7bRrYbryCSAHQRB7O16mN9tOvyo77D/CKvHWoJurF3V
	e12nlz6JSNrjrkptMeKEmKz3WG+jt7p2qg2u5AdcuKP4mHVAJBIHpmLR4swLXfSt
	Xc2CWGM6epoEGFetBXBMr+macUWmG74y8s602If6T9o0aK+ohlvaj8so2c6CmUnS
	ATJOeq14cxUZxJDp38a++Oqy0zMg9uYxKH326BV1WpBb2u3eNTmue5Z6XZYzu2yp
	iYLfOA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc436-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:34:57 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce3e6d577ffso921521a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644096; x=1798248896; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=cQi3n15Z2I8l0+8IB4IHvM3BvtMUlWdmupJs/GwkMFtSHXQt+Iu09bC/n/LrzToBZ0
         QX5d6/GG41Ycoozh82CajN/oKZ+MpyNsfqEwOEk35QNT7h951PZgyzc2bGoeyHDrE/FI
         U5j9hE76/TQlBAUNdRKv5R8Oq/Vau71zht7Rw7IWDurjlXPA4/Iz4UWIhttID5x15uLC
         3PS5ULeNvYM4weEvr4V5B1GDWCKNmMZ2WGbTNXI329el/Cea3sgg4BOZWJnVP6NhTyUr
         5YqXSh4/q3URRUJhYIl9qpcREt7QHAMgpGasfl9LkURLfaqgYuV514KvUsc/PqIyIOt5
         16aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644096; x=1798248896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=y0mPjHDVPmodrHyzAHeQo170hwuV36OqCHCpNDlQ6Nec40EDYVhwu4qy8mtvvpvHnB
         gtLP0gbvQP4rsQg21+wd/rhqU96ks8OEi0OuBpkxTRlPIdYNuKkVBJ7xFVLBmfG4eCKB
         kPQmIiEkL8z7bg85PXmWwxs9aqZBPOodVMtde96mWtRRpBCtm/TMmQqx+nzRsRDTnITV
         3402F2her1jpcXk2U49uRgULi8Sww42/vmTYGrppJ4Ry+WFWtj0oOm1+dM6v+zjIQKZ6
         2fSFcqY3d7tFo2Cl+flJvpUsrDe9tVf2C1/xjfzvbNgJFUawxAQU6E4+w8UF/borVUHe
         U2rA==
X-Forwarded-Encrypted: i=1; AL+hErEjsyyu1y8TMCQhtCJna/lV+pnUU/bdwS2KzuAXCi2QpKvfmJkZu/LCr7nRjDt3t48IcYu/JV5cBvhCHs4m@vger.kernel.org
X-Gm-Message-State: AB4q+uGGhnRuuIIL1m3j4RwEH83gq/dea8chm6luWhFyQZ/jI1Dwbwln
	PiefnCqEeb7q1tKFM8YprFJma7inSXVmLfoffK7CXCWllpzJl0nvCXxJefGdb4u8t+zsm27IXgT
	hXAAugxqxRLBHfLB3aWEEAmE1XV3Z6L8ug3zVQaGTyOYujXegJtJeYlTCAEFOFWGfFugx3V7qtX
	sh
X-Gm-Gg: AZFdTZcgnMydyj3MxxiGaGeO9Ub6DKNyuLzhZaj7sOlOHpyccevS0/vottOmivXnR5R
	lr1X3BcM/TRt6QYeKP37t24OdpdORf+ZxQoJ3/CH629arVzXM53so2jAKpSyh3UFsHjejpfLLwb
	jV1pN4K6jOa0y0j/sZqN9MRPOANOn17VMdjiiMaaIM8z6hQbsK41ymmxQBXAVLSoI8HaLQXQLv7
	NYxZWEVnft1JojOgJwbUfDhaeppivSTA53bfbT3jIsnB9JUbuJtRnEa/LvPYHa4ng6J/Gz9h/S1
	KWMZYiYRCTJgXvlULGPg2yKo73S8PY8WHrAcQ+rXhvnIBemTX3l2Npbt+uTdPAKb7EYdxCuZzuJ
	m1vkaA+xrjZaNoxfyFgM1cgeYrWUO5P69eUXU8ioo71RjxZS5UeQQdSvp6TDLtNjsr4fv9FqgS/
	ZOqvAYAd/ACU4IjO7Bn2E=
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355584637.6.1797644096187;
        Fri, 18 Dec 2026 17:34:56 -0800 (PST)
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355561637.6.1797644095713;
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:37 +0530
Subject: [PATCH v2 01/13] PCI: epf-mhi: Pass the actual number of MSI
 vectors to pci_epc_set_msi()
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
Message-Id: <20261219-nord_ep-v2-1-1e2287dffd23@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1197;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=oqDwSMQgr6AK+bPqccG67m4h0phy0oFpUoXOdOLOI6s=;
 b=H8ryA54Xl6yScK0eQMj+XpXnlDd5LfEPj6y2feT6SCSiLVz20GM/RkvJXpbbKwpVBpuGh+MuC
 tSDSDZinQzhB5oYm0GvlwdkY8z1wzSyMUldr7oB8qqnBPP6xc2+lWfe
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: Mu4X9mf1eybno03vlCswWxMwQudf_KMH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXxCWpawdfSmp0
 vIynQb+qQFYJCo0dtiqZpJB3jN4cZl9VyR+C4e8yC09IrFoljY4R6YZhysdoYdVAx45OrzzMXNx
 BWUeRwmM1z0hFrrKl6mvu7T4ARRYJVM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX8Xys2Dz0wYyp
 yNtfd1iNHKww05OqA21R9UrChiTKwsXcNt+g/7APZRYfWgeuQc+GHF7DFnOjae7mRggf0xwT1gY
 Hg+EiQ7hwRkMktTlNdQ44PNAp+JJZT2RFdbpVgMOhE3orBHA7cZm/U/S+ZEdqRl+lK+fS4bqGWl
 rD6vxXm+gbtC3Pdu9tvuTRybks+PqmUMDJ3xl8W7xLsXqj62C4aaOQfN2IYpaGiVbkI7Yh2/Tzj
 iiHeWdVbu9Idc/HKfJmwcSADIY0hcGgzk0dQMjtW779byI7CjBZIvPzqgnwi6v4oSbk3HQ1OcwI
 birOK5vFy6QUW+tmdF5MYckeZUTsy8nRlZ5B8M/31pN3LWDqh2VYisFLYTNxsQXdIrfaenpi/Dg
 4GASUwYvIb68ozd9Svu7eJfm0XgBNuJD/SU7gMdWyVuibyyCa1S7BvmDClXLEvVHI58FhF3Cjyq
 BsmSV3N72h2aX8HByTg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25df41 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-BGyM8POLA_osPWRVsoA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: Mu4X9mf1eybno03vlCswWxMwQudf_KMH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190005

pci_epc_set_msi() takes the number of MSI interrupts to allocate, which
the controller driver encodes into the Multiple Message Capable field.
The MHI function driver instead passes order_base_2(info->msi_count),
i.e. an already-encoded value, so for msi_count = 32 the controller
advertises only 8 MSI vectors.

Pass info->msi_count directly.

Fixes: 1bf5f25324f7 ("PCI: endpoint: Add PCI Endpoint function driver for MHI bus")
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index a633e47edf2f..52cfffcfd5ca 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -730,7 +730,7 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 	}
 
 	ret = pci_epc_set_msi(epc, epf->func_no, epf->vfunc_no,
-			      order_base_2(info->msi_count));
+			      info->msi_count);
 	if (ret) {
 		dev_err(dev, "Failed to set MSI configuration: %d\n", ret);
 		return ret;

-- 
2.34.1

