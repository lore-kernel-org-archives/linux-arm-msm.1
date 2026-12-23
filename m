Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004581;
	b=a+7cHpe4o0FHRKUfU2k0fA+RbSlqN2beSxqYAygK1G8S9NH/3ACmkLKY6+BaEe/w4Err
	 w/n2zsvKN3Em7j030hX9IVz/HBMvl2mGadlmqphGgBhXUVvblElkqP39CPEoyz+/wsnpx
	 t7szbWNSa72Te14CJqKIQJSSTTNNNM10OK8QUeDlZkibhl8asjbhcFYuOCWC3rwQQf0HN
	 LiPkMdr1tuyDPVm+f7wRlfZFnL6cx7Eaxm5jUCEXfmhCidWPzB43UP8T68FaUizot/h1x
	 n1TlbCTnHC697vykGLW/miprxLkYHhPCcPO80U4SN2DlTAEpmIRvmuMGu1nl7ncsKDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0d0zEsA+nr5ixCxOuFxqeNKK1ktQ6s91o2lviyRXl38=;
	b=3u7l1qgHcJ2NyAVzZoirtFToCgd4RqbwQ++xmxxHmucqUH51QS8GTTmGXHXAxddLXB6I
	 POneZRhq9cS0AxaTYsSIpIBm9d4QfkvWD1uj0rv82NHAxs22fWfxDnLYfxx2ku+LlnYMP
	 /YFbN7DzxR5FgBIr9ZIdHECVLZMOlJZM0u1hoPiqGVl9mvleZIPEBvZQRrXg7Ji/bcWaF
	 qyhc3KBxdRxwKdg9cqT1CsAGfh4LQQ4RhxlOx3fmWFZBTx+Dpv/YCOATPdl6a7tBAQg5E
	 lmW+slO0rbUNNaQB79/vP9JKgDO9jIsTZf/xqs7DxNv7HnOjrhDKLiwXOV1y2mzFe7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DMK6Rh8K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fwfbgNLU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5328A606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5328A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DMK6Rh8K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fwfbgNLU
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Ofp1646397
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0d0zEsA+nr5ixCxOuFxqeNKK1ktQ6s91o2lviyRXl38=; b=DMK6Rh8KW/2t3ywF
	EERDS40vXWWT7q3eQ5kRyOWfgkyXMZvzx/wDOaNngjWb8F2cjRI6JyKFzSxyIRKN
	fd+T+huS7y0KyZmdU8AtJmt8K6Wje3hSzphcB9ODlX8YsafWgWetds1pwmiTF2nW
	oqEAgEjV012Ze4qVDkVcEFgLQIRaZguNICKlKen7fvU9U5O/I9XSUcLIj3E5yfoF
	HPvBWQAEM2pQm3Wd/xZV4JEoGcGucYQJ8qtD/9jQK4diSO+7KIb2MauXJBdMZR7m
	B8UA6Nm0tjTRUqecXyUlMon0iQZ3z37zRLeD9OM4tiVYRd/18qfJ29YYicJoQzXx
	Kc7lZg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww3qs3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:00 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa164ef9bso4505166eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004579; x=1798609379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0d0zEsA+nr5ixCxOuFxqeNKK1ktQ6s91o2lviyRXl38=;
        b=fwfbgNLU7spU/FAra4XLwJ+bMNIANNR+W8VJQ2ecLbRgXsjnJ6x0gp6bXZN8GSViht
         WEAWkqvqs3lJBtcZKOq0DEfxyUZqr4FemS2FtKFRwJ1rkCwHm5PwrXuhTl35Om/0hgSZ
         iqPjKkbMm/REL0VWoEmZneD2y5Rnt/DldVfSE6BrxuNQUshRjX573Eg8xxBc9VaSPkii
         DCI1tDHJ8u2MKswwElBF399nhaGujFdlQ71w4AlkiNIlLLznO/2AZOox2hkfCLm+xsn/
         u1ngwYcyBD5QAscMx/+q+56jM88jwu07tPpRFXHHc9RjI+zYt1jawtJ1/QvBcN1yK9vj
         InIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004579; x=1798609379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0d0zEsA+nr5ixCxOuFxqeNKK1ktQ6s91o2lviyRXl38=;
        b=XYF9zv3uR2UIsr719l2HSW9ytvNRilqc7MB0JF9JDKaQcWMZUkG41x2IWYAWYI9nvH
         sbIWQZPxR+oPJaXYgwQyrIkcv1yOsyc6s1AhOkEx5lOtvmrUMT5Nu6o0pR6t3CO90Q2k
         dJbf+K+8A4jE9jNwT0zxrqcf9vtbA3ppeEu2GvdHHslJK4FTpGn7bcGbrLRVlsfRh5dT
         PFawUYrldsUlz+sTPhgTYy7eOZ1+hWpmX9/tfW/XON97B4GeqyL/ppzmay1SuMMJt2bG
         mhfN6Mqt9hf9PwUespHx19a3WYbNdQExSQYIGzJm9ld85jWMvdHF9iCrgm+AAcfgoweW
         AHqg==
X-Gm-Message-State: AB4q+uHH9CJAcvp7uS3/PB00G2eCKFCPxbhOXi31PoRXc2nCyS18pnO/
	9MMvEnXCVHy9I4iQmsiJXpwmER9mP3R7NhxMUOam6TpCBB7MGlVjcbURzK2zuLD4NFsgOAgdA5+
	qBAabPAxi6r9HRB6dA2FZZAzT72a3kVB/gKnm1jaYKURHDcX5Gu9bpT8/id34dFIq7uva
X-Gm-Gg: AZFdTZd7JKBKaWH4pkWBHd4OAdHlYdFdjholh4PzLhw6/uVP/+dZpAR+xx5kI6Hu3bA
	mhuYet5uiQ/ABULA4ZG8HDqPMIWaJXvTwPOH4Re3hQW48kkeorcP3dfHkfSXBlN+ObfWsNUtl1Q
	nZWN72VG5ayXglGVGfSs3+FkeH0OHNITUfP6mpS4jwBnurpanuOOvtCtUuKrBDMtAZrKF868l52
	UHh/QdgO5kALMZHI9T26JCpGHQlh5xVLmYox+tWLTNaUeT3YLWBTF3diUcqt+Qi4Mw0Wx+bgPXE
	JxT69hsLcDmba+eguIYJhLQWqIynvrEPkx6d8w0g3cGwmo23+NbGeUE4b49gdtZqXR63tJHIY9R
	SdK5QI4a1y6F4NS3oUoqmxF7u7J2rXvCmYludwsH60K4x5YgRFPnkCYaa2VVYVaBkpi+Fllp2/L
	OQSK5S55/V24IfdpsuWEY=
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr6416625eec.7.1798004579418;
        Tue, 22 Dec 2026 21:42:59 -0800 (PST)
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr6416583eec.7.1798004578909;
        Tue, 22 Dec 2026 21:42:58 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:42:58 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:46 +0530
Subject: [PATCH 01/22] arm64: dts: qcom: kodiak: Add interconnect paths for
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
Message-Id: <20261223-qcom_pcie_opp-v1-1-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=1690;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=woerLvSkCf3yZtmkF4rd7NUZCmimvwnmhwkyVu7qRC8=;
 b=C1sRGPkiGSEZnCfbzm35xS23tQm33+bAWjoso+VETUX3s9yFn74J+boHI4Er1sOihK0A7PcIo
 +aHLL5vA5NwDlwO7rHeLVfVE2Doab02XsooQkFinys4kYGExzEwuiVb
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b5f64 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
 a=sZ60UimZ3rn70fEZ:21 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: axyZvci89u56NJxiNL1IjfIdwpZKhWOV
X-Proofpoint-ORIG-GUID: axyZvci89u56NJxiNL1IjfIdwpZKhWOV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXwKh59tAcFddP
 85yBn4UGaACqD8rMMiRcrFM7lHUw7DeYkjc41KWExWL6mjzRuJJOOSFABFjG6hNAHELH1J12+Ll
 TrwAQMbnN/HhYTXPPn7eloajaUs0bzE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX+D35bjaoWkrL
 wffvF72jmSl63icIKXllL60UfVzxi52MF62qCrvYxJE32jMeE3dIPPLDJxUJ33kx3INsvGkQKfg
 qPgs10jGdXhtvdHoHXvKnZnv3ZFPvmS6CLo9MB/R3OTVuXTgD1fF/FAU+oR4UcRWEw8hfiGLJLy
 VdB8hMSu9+V3CLOG67+BmgLKzfbm/If9ZEXooTknyCOJFqvDX632XXNEPVmJqTSllu0Xmyz/cGq
 FHUdfAl9dspAFtRaKrLsGY0v2JyCIvhbQY+8k4vPWvBVze4uiykn4zb9Oo5IV8UedtYn4WEdyUM
 Ym01kxkLxNTH/oxc3cRJTKafwLdZ4DlMxP7FRiMONRGYOOUFcI0xuDPJzZbbvlR9qL1jzXifKah
 Jywgbec4que2NRF8YzkdRBc0TdQr6gO0utp/m3cn2ajQ4y1mwjrVMWNn8A9XxNe0H0qwdxJQtys
 2lK4fvysvt7dX1bwIqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add the pcie-mem and cpu-pcie interconnect paths for the PCIe
controllers on Kodiak to describe the bandwidth paths between the
controllers, memory and the CPU.

These paths allow the PCIe driver to vote for interconnect bandwidth
based on the negotiated link speed and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 057d7e62b2dd..47c8bdba6648 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -2298,6 +2298,13 @@ pcie0: pcie@1c00000 {
 			iommu-map = <0x0   &apps_smmu 0x1c00 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1c01 0x0 0x1>;
 
+			interconnects = <&aggre1_noc MASTER_PCIE_0 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc3 SLAVE_PCIE_0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_0_BCR>;
 			reset-names = "pci";
 
@@ -2427,6 +2434,13 @@ pcie1: pcie@1c08000 {
 			assigned-clocks = <&gcc GCC_PCIE_1_AUX_CLK>;
 			assigned-clock-rates = <19200000>;
 
+			interconnects = <&aggre1_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc3 SLAVE_PCIE_1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_1_BCR>;
 			reset-names = "pci";
 

-- 
2.34.1

