Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015343;
	b=wH4oYWF6WS5Hv/pjuqpYGbT+MTXDwjzgF23p4ELICNiy06lPWTLfxBMg2w7/P2DZObu9
	 +F/pZEQeN4SjI4EKaMzcvnxR5Btg1ifh6dy0p5Vlr2RWU1CySHNcndpdkebYHf/aqUMWD
	 s7tb9I0qF8sHFxdqU1PGpMk58R/JcL13nWf3Luz7Q8VkCYyh1r1I7PVm9sd7nOltox8Cm
	 GZRDhbgqdj72FuuijZtd7+RFKgxE5zUbcBn02RUGZ3UjXsBSuSZ2nQh1KYbc6CJc5dxEf
	 hW0YvEtmoVIzugylCxrvnzBXeDYO6ivzD/jfUfEgUZux9P+Q2Qsq/ariKQI9QTexeSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
	b=G4HJ15ZJ7IZkLS2HXWlGk9sgMtBHL6gsNMzRYvCgjhS5dfxbiSpRw8p1l9/y5Lmcou3S
	 fwFhMF2w2mjFO0BGuVyORleptPSh47B2gNfIZixwN6ZBT2LSL02te1j/pHozrige1s+21
	 ToLoETUYFmQJ5Cgoz6I4hImM720jRDYNKFL1cqybnVS4kklUlNaJQvj1QujnR5eIbsk7h
	 USrLkFQbeF+JqUQzD1DhE+0E64+qQRjFf+pGpU4gB0Q7MUtEC/59x4q/HlfUgwDzXQydL
	 UCG2e9HtZhpajqyxdI5/i7Y+rs9fzfUu6wthgQtEYs/KhWK/w3FAjIc2iTXCrPlBDGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058F8606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058F8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pOls1864402
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=; b=TSnMtq8O/FJKe0Ge
	U289AMiGSIBH7SW52tm6AJDgik4mRYwt5TWGYw8R5tq1vaT/fhyXOyu124To5Df0
	7FNIIuPJtaJnNvsXnn5/Q81nd8P/i/hJ5Rm4ynn+ZWhKZxljHvmT6D0I3OxZKN7Z
	jCvurpgwklxpDVNUNZLb/Vs2vCwXlwE0UHO/EJXNR4yXTZpUHX2N6+gSGa8GcEKo
	66VQeKCtPEweo7sRDDfPyK/yG8/E5d2eS27lBztaCMbnCM2fMrx+e1ex2kF0c3Hu
	Pb6whSVKVo6LH0tBcbQa7VsdB7mBlCfSM5fAcd06E6cxNU1wV3kd4NWMQs19QTeK
	rtO1jA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bga5y1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33bf1d17dfeso190865eec.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015341; x=1798620141; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=ITp7J0pQSweSyIo3CDnOkI1lCYutndqHwr0MpZG/ziK4PCE5nKgDJS5UjM5LMjGaPw
         Madj+odRrGgoMRXo00HVqVk+/pY6yitVpjRPhgVuwITk6sV0dfyQaMFe58OyXVWLP+Bh
         1+72jL/ISMQx1uY3osRvd077UQn1tC3D7xd4a4JL2n6pKRJOq/zi1d3M4mv44W0h+knV
         7hAx1sXT9mPrRLDsD2tRMKnLIKaLatdDhlhJpSSNAEM5r3IsOtcVXHLYuISrJU68XuVX
         uzrkLZuKx1Qs4TXkau9pZv6ck7IKRreC1uBjgXlCe3klKlG9iT2BkpUGJUMWmRYnO/bm
         JHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015341; x=1798620141;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=qCHHMNMGUlZol2XQWPxf3Hap0or4Dng4jXpJa5SVUHGjuzg69xuvshc4pRIhGFYlSo
         xNOzfSKWOFRgfQ1yZP9g/beAdAyskePZ2SiP0PTg+B/pEtdtQOJLlbuQgXUFTGzqltar
         gcBA8UaPLMX0f8y4PVOD1qzu9T9Eg+JCsdk63dL6pQTCjFus39Eg6L1vIfdX6LJH7SEc
         gs/AfRXEFS7jCHi99XG60SllfQvJ9xn1gxktuhIjM5vT7BlFku+zBEmyTzO6wHn+lU/W
         j8Pp6KGrl2qRWDmpscKkdk2Ij2cj+2KEpMgo80/cv8RQpT4IRjKYc3vMl2C/k6tbSgQv
         x2Aw==
X-Gm-Message-State: AB4q+uFvBy/OdjHU9DkQeVedQHplCsdH7kmUcIvxDVqEE6v+HlJ7iVMs
	1z/4TtcTEuvgD9PLNT/i0D34WR/jAs3R8moGNvsF49ljE5sormlg2yZ7akijzFlFkgozAYch6cC
	iZW/MNrOS/51rmFRyUBqCKLCqJ+Oafhl7SQEk0kN+Xp6+QPBJXfG5cbLo6Z6L2HUmNb+q
X-Gm-Gg: AZFdTZe0qNqbJJvjHL0Le3uTm29CCJwWZOWNmr079QWTjsbFV3pyL6bbUbqU53bz+h+
	TT95sIm8jG4xaA/E5ESHy/OZLHxmcpQyR2oaze8OVrqLLhXF8d64s2+fOEa+y9NNsBDOTt9VkeV
	vVelu9pGtnWyt+BXMZjBV00iDp38tv4lPbcOrCeQNkzxyzQbHH/DFF6XWh81F8GI79K73XBz39w
	C3vfEAMHFklHoN5XHXIrT1nODiPIpMpr6jYV34JVX6gURt8ggGD51FpFJFZyrmbIe4K5jSlVmd+
	JarMUBtjEzbjafx0f2n4X5c/Y5Mc1P4kIiv02jjgTu7vPNTwO+rKgydrGfNmH87eHLtKNGvhn+v
	ocBaryNl5402Ru+XVHQqA6X8kGsEAVUw61h1fnd6cvtqM3xUpX/kDm4ml1//LVmFLlOWJrzFMpX
	0vxVizDiM=
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944729eec.0.1798015340906;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944689eec.0.1798015340328;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:57 +0530
Subject: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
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
Message-Id: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
In-Reply-To: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: CNDnn1jiT2CUPmmmM8nWurQ4vwMW69hz
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b896d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: CNDnn1jiT2CUPmmmM8nWurQ4vwMW69hz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX/w2J3+zT6QEL
 fP66YC0EdeoHOYbZCZYbichzoXnEf/j/VJck7WMXi2jytmNAJtOcPSFWxJML38pajlWL2iMJtYs
 0PSHy0ZEi28Pg1TgqVOTPaeJ26DDegk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX3Y7k6wISpSk5
 eyTad/trVCACYNq56hpJnHq5Ph6/ssNjXWQ9PK9Tsz2Iqk1rkIaP9J6+26D/smunSfejm4dMDpj
 87lMXc9Va4VHrTP/ZpM6MrbYmsuVzkydhuk7rU+yImw4KMWgaB9WZmIEM/rNj4AwtcFkcWGyQO1
 vskbCMzoXMmhcIisU8epUxD+zjvRYDCnE7IXwuu+3rdjE+RRqTRbc9ZqkOlu02IgMZRl4FfuAn4
 TapFRwbFZcTRlpppzs2AnEGyPuvA7h+OZcZJeLQPeghRZUbIrDmg+CN3ovKRDcqqASBzCjohBwA
 snwKhuTNZoIXO3x82Oy0LIOyrBaCU3z9TF/UlDBIaamrf9AgzKO2b4jwR7S9IlpFCPtovl83WvI
 xl3Iv71/1Io9tRhdfWtQ+ACiHZtQvKFwRFafEMnp+xAmaFFCkRoBGc0Tq5/iJOE0WJFrkWzuiab
 7E5QQI0Iw891eB7OK0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

Add the Qualcomm QCC2072 Bluetooth device (PCI ID 0x1112) to the
pwrseq_m2_pci_ids table so that the M.2 power sequencer creates the
auxiliary device for its BT interface on enumeration. The driver data is
the auxiliary device name that the Bluetooth driver matches.

No devicetree binding or compatible is needed since the Bluetooth
function is instantiated as an auxiliary device and not as a devicetree
node.

This is why an earlier version of this change, which stored a
"qcom,qcc2072-bt" compatible as the driver data, was reverted: the
compatible was an undocumented devicetree ABI. The name used here lives
only in the kernel and is not a devicetree compatible.

Link: https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
[wei: rework for the auxiliary device based instantiation]
Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 43eab3582d53..8f036eb492d2 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -242,6 +242,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe0ee),
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
+	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },
 	{ } /* Sentinel */
 };
 

-- 
2.34.1

