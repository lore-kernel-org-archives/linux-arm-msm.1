Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004592;
	b=KKJ2B8IBa+q22bMBDVmpX6bZFk9pWWIbEqR6MbGSTOxvuJFah7RSKAfkLo58emaZqSwj
	 NjYuxgBj5P569OLLe3zR2PFnblLhPGJwijHqjynWBvMCJJWzVzaMC6HJIPHxotJWp5AFn
	 aXNi+jryfYWQMdDKt7IsXL49rlRnGpvOHn5ALW9WrQRxoQJ9Iu4KeHzDmHqu1Ucm8KmCD
	 fShgtKgP9J4JLN43zmFeMmbHwNyuieVVcwkv0OABvMwDnm4jCef3RzcdTNGlpUqpvN4PG
	 mxBZM5S+aUIuwCgCBHrOTgTBTdL+Mr3HyB4U11vX9lMNPDMt+csQjbnhSGAyM/SXZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=s46Qi9WUFWpFk2OudbedkRCDMtxkvlYFcfuCNbnI+8Y=;
	b=Ak23BkPt6VhlmZ8u4Shq4UR0f0cPpHvAliBirsqewMXq1gDFWclzKLbhKLC4B0vYdKin
	 grd84mt2ScyMjcBFWd9gLtJU3vT/7gbeC7sxj98V/kD8HqumA2PTlbEpyrG8x9br2tyQk
	 X9UJvQ0pKujjb2TtRDWZB9+zdyU2EjFoEhUZImSSNOyxM10hyZWZ0nJqU9PjAbJ7B2o/Y
	 VMCAIKCQywzc3x63EOMtJUgx38hQIfzCkIaefchC1jrWRjeBfv0+pJflOBUkFWrhO+0ow
	 OAobYDdB9/ocREeZTm5KRGbj4l8yoOi7XR3K78V2X21lk2//vj1iX5sv76wPPeo5COQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdcR7HvT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbuI3Mpp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3851D606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3851D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdcR7HvT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbuI3Mpp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Jo03597308
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s46Qi9WUFWpFk2OudbedkRCDMtxkvlYFcfuCNbnI+8Y=; b=YdcR7HvT+BNT+ved
	t3VAh8m4Jli7bl3n4WPEmZbHU9nEKfCpO3e4h7bHMWCJTSO4+SQRXg0UUy6lABhs
	hG9CddzFhQtQINdxnYhGig2+TJuPCPIzxYYOf+le1uY7qGg8jDv4mEE9hgMVTINO
	nvF7rFgmGtyUH8q6I9eN4AcPSDacMDhIaRTplgkUNKlsCu7UYNUGgwLSK14zuGgb
	2oMEZMjJvRGi7bunCTSQSSiMj/izMU9nu9r6vMEMpyRT9tjDhjvG6MCvpVhu3SN8
	GkRPBddUjC+bblyi42wqo0dHRMoWcBNCJyvP0DICYvQQkWI3BDjLgiiiAo1s22o+
	iWb8Ew==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqtwvc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:11 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c04a487203so1607162c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004591; x=1798609391; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s46Qi9WUFWpFk2OudbedkRCDMtxkvlYFcfuCNbnI+8Y=;
        b=NbuI3MppSPjV7B3H3Wg6A1F+pzRID5lSsknHmDL39ViNQHNNASJ3dZ10ybHyNzdLeU
         fsqgVMFWobtA03uFmB8BKBM0JP19+63ekSx1OXNUlMXdyaHKMYbDhlUtURgWyy51ni00
         HD0EDY+L/CSPHrtGmHATID+w5MiLvMzgsAcXZU3krWnipbu7NE3yamHV6/D0+fYeka4+
         0LbCvUNaC1GGBiiZRpsMm+zILeXPMzoeWhrJ89+z/LlJMeM0n8lTipv6JVbDVhgwDvUT
         kGVXp7fKML0J2GherfYIq0WjAjYgbfmlr/SiL9kXMVHgsUZmIBsQZOkfST4NAeIUcUpQ
         YaHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004591; x=1798609391;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s46Qi9WUFWpFk2OudbedkRCDMtxkvlYFcfuCNbnI+8Y=;
        b=tjlctAJBcq7YboAdKINute+zVFszh8VHqkkg+pzktvCp0TpjNhh5npaS9STrn/wR2z
         f/t3iDmRxCZ620oUYiHE+7i/1asgG+nxRNwCD6LIZ/cUnaoqiKjWMIe2bKMYT+3q1Po6
         JAk0//mc+5LxqPdMnZMf0O6/lYGk+WJgaHjeYjC/mlAkKJscxTp1EUM9oGgfTgEvKANf
         SDcfiOt9MOxhR1vJZZbWLhjMvexpAzkIM/QIxwwViRMv3TumLDL7w34Pl/LpAvO98K8Q
         Kp/TdBN7n9kEvAcMmVR+YE+Zrl5wKxn55fRX+hQr08xGuZ1iHVT+RugYp+oZrl2ioQ2w
         2fGA==
X-Gm-Message-State: AB4q+uFLCAA9nb/Q9bMEoLQZLJ5b3HV9uKss9ox2/qY0kWqtqd7bYpEb
	7XSd1hZ5TbU8xAPBpfuZVXcATHWhkYs1MTLMtWZNUUs69+HfLopqdh/HutUuGj8eYifu5IAh4Cv
	nDxrzJrJCHN6NVd8WdBUfCOdpHfcOPOmj2HGmoWNMfA02KmMjfwkaNISFjgHYteGV8FbiyJoMs3
	f0
X-Gm-Gg: AZFdTZeSlMFRdgyLdgP4b3z52hnJgTmmzsuxIWhi4w6WEyuxnqjzkb2etF0058jOO8L
	uD+EfPD8VeqF+Yg9zr1sqydGdOUTyMvIty0dKP0UA+dINeoTXu42He2UAf16o+pHnAWVbgzz/YE
	gADo2iaFjzysqkL0kq4ULOSutxpNNBdOLY9ICUFRNxI9Tc+HG9oUSz9sPnfEthlBHTNOLVlyKxF
	Lpkaguq/o24XdY6CHMmutnfeKZ+WSviJDqrSJHbA+eQ8H99DzszjYqPTXBQ5Tg26qbh8XIXht9X
	5kdGHQ3xZABeP0NmKbFmj8HTK5km7h/IyKypW96sHi4iBw5bRtzhMYTP/X6cVOorcU6PTzzWOJH
	8EsQ9qJt5G3VUiYphNfrJxUAhruH0EE3eh4stmHT2Gt+LgCKj+hU8aEPKg/n0anTqxkbXY2iq+T
	wzNdFskL2u5xKOMNxu3yk=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr5412766eec.23.1798004590734;
        Tue, 22 Dec 2026 21:43:10 -0800 (PST)
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr5412744eec.23.1798004590162;
        Tue, 22 Dec 2026 21:43:10 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:09 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:49 +0530
Subject: [PATCH 04/22] arm64: dts: qcom: sm8250: Add interconnect paths for
 PCIe controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-4-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=2564;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=FKD/kRyhlB/TL+NaS7BVYoK5yD7lUyd7miIgHqTcdd8=;
 b=t9g3PI4jdQm9PsirdHLTkjvoc0bsu/qCR4pie/92I7bjXaTmpFYsx+NWdcB8aURDxd6/EGOB8
 Y+1CyJLOtcECYi7f+tsm9n/d1ERiFZldFOfUHK5V8+8CWQSh5QMYpQm
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: MKkb_GgM3l9KhMK72qGUJ3lzknpOww3s
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b5f6f cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=bvY3E1ByFFb03tV5gjAA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: MKkb_GgM3l9KhMK72qGUJ3lzknpOww3s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX1A/QgJv7N+4E
 gfmD/f4MYiFhAdxvPOCEEFAVeRjcc7VnSYhNHgSlpCBo2qbABcKzjMV7xSyQ91mAuwu7xGZ5grl
 kUyR61llU3bR7P+mhb3ZiwWs3Zit0vU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXx0y7vQSWV7Uz
 Fl9OrHRBwgEXvFsJ50FogC+A+/VJzPP31IqCrpW1fs3k6J6AxGKcqCFSn3QxERZYNcmHANswv0b
 mlyyLjd5nZ7UHfGOX3PUSEMb+5y84M15Iqz7YO3mEmQ0+j0GabE9875LsaSQ1IIX+HVUoXEiRa2
 /eyw2Zs3+vxA56RhK6A3Nv0wGAGJmCKU6xNMKL/R6Ajr/jNGBtLN++heFHfD1k9FyTZwzGmgKK1
 x2eyugFFr7N/IW6kHmmhnLUuEmNv/cofbc801fQA5bZcepUOuaDTU4XwSFzcShrPMHpOG4lLrAm
 iLSK/tJZAxrpjkAUR9YJBVhaJfAp0aauwB0B2jwBTSsYRXRvShscPBqz9eshj5b1VYu/LidGZPR
 iKAEfd3DLoxnz+3HqdUYqoSACJ/o+j2nDCYZGszXLYYZVADHa2E5KJYjb82+wei6w/O6INbhJK4
 zOY9CCcvjEaWzAdwfsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add the pcie-mem and cpu-pcie interconnect paths for the PCIe
controllers on SM8250 to describe the bandwidth paths between the
controllers, memory and the CPU.

These paths allow the PCIe driver to vote for interconnect bandwidth
based on the negotiated link speed and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index f415da478c99..28101b7c68a4 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -13,6 +13,7 @@
 #include <dt-bindings/firmware/qcom,scm.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/interconnect/qcom,osm-l3.h>
+#include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,sm8250.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
@@ -2202,6 +2203,13 @@ pcie0: pcie@1c00000 {
 			iommu-map = <0x0   &apps_smmu 0x1c00 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1c01 0x0 0x1>;
 
+			interconnects = <&aggre2_noc MASTER_PCIE QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &system_noc SLAVE_PCIE_0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_0_BCR>;
 			reset-names = "pci";
 
@@ -2327,6 +2335,13 @@ pcie1: pcie@1c08000 {
 			iommu-map = <0x0   &apps_smmu 0x1c80 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1c81 0x0 0x1>;
 
+			interconnects = <&aggre2_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &system_noc SLAVE_PCIE_1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_1_BCR>;
 			reset-names = "pci";
 
@@ -2452,6 +2467,13 @@ pcie2: pcie@1c10000 {
 			iommu-map = <0x0   &apps_smmu 0x1d00 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1d01 0x0 0x1>;
 
+			interconnects = <&aggre1_noc MASTER_PCIE_2 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &system_noc SLAVE_PCIE_2 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_2_BCR>;
 			reset-names = "pci";
 

-- 
2.34.1

