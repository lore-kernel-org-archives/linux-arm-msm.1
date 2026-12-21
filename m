Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871745;
	b=jZJbzO8FIFPlsLE3/bNODw4L+jVCcXqThJUACAfev0Q7iChgYix27agyuJFWHP3/MwrQ
	 w2td3yk86jeVgsuQ5FJpdteFlUKrpx3xqUPE2mTI4lq5as4hEmDc/us0GnzsF4/IQtccB
	 B+GZRGaGRVbFLIRn0WIq0Ld+Ylu0h89FtsoGOtrKQtof+kiGDk/hAuXtGTbM5cTgZIXA3
	 XuS2GYbl2eOFTXFWFJygnSQla4DcAhQQXKsyAOUClpNTn5J3uw9RF3aQmvS/E0XTACPSW
	 vHpRrC9aFtN80NHHS3tJblKBMeD0+ecXrIIlw8blblTsMEpd3jaw9wB5yeOAcGku+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=;
	b=GijDjtSjvJ912KUlXeXAUvqPOhcY0hPxYuflYjUKGZk2vp+lXilirGwiEtvXnSvMCTor
	 kSQ95qAcf1gogDHc4UDRgWNvKog7LVRcAH8C0o5pWsV4SGFBOhQ61hmur9LlA5MTLOgcV
	 R2HjATnorBUpok/D9SGEX4YNfIqtkrBqSkfSiHK+zYS2JRe9nxn9EIJbr8RwfmtRefPI+
	 1IqBZI/IqO2danQZcTm4hL7fGe3HsCfqrswF7/wUDZxSzVchwi6Nqs3GHeHOg/4RbuIF3
	 r3cSFbbuo++UnxW1Ex2ZNQ482jF+0MAFkChYHEu3IiYiUlrITPZXiEYQPtUmZRbB4lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pf1zPDgA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VEVxQodE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA37606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA37606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pf1zPDgA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VEVxQodE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQQtf624029
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:49:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=; b=pf1zPDgAlIq4y+L4
	2MmeYimC5UcLWaXCGekiPZaTeK2reTTApPWaG3I29fk122cFXu8N+E4ZEZHxdSA2
	6QE10YdH5T4p2S7fERkxG4eFqruWAUAmNYR9t8Vd7/5IgCano2PjXusJszjw47IL
	TWWGCZwFnWYv6IJsJjnuHDPmQKhtxRdjfMRaV9FtoqtrT5ICk6ufbxD8oX3idIZo
	Ox3xf0e6kb4aQAM31nEjV+CuaawBrcIww0DzBj2ZEzFSZpwfEo2f1u0NtXtsDMMA
	b/beogPqBDqjtbKTBJihdPaggWaw5HB/4W0KXKiVYPHkXEhylLzDFsOoyCqgQ3b8
	X/GJCQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aj3ua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:49:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f56acfa90eso34130565ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871743; x=1798476543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=;
        b=VEVxQodESWiy7HqeoAf/95CK17qvV4XPcJkmseBRgoVaBYVD/sNTorXjuKeULQ+w0i
         qBve/zOkbUoI/oglzGE1vfoy8x3jpr1vPvLyOjKbUtMkmuDSie/rhc/fHvN8BrVeqLH/
         psTrWKAFJjBytHF7Y4dri3/fLCi/NrpF0nmWIrtfb+ITj1Gzglqco569h3EmW7K8EfCX
         ng6UWetzgK2c+mCnOolx/pq7Bwp3sPpVFnt7c7BNYtQskQ7mW9ESdNsSXvvzuhNqJj1Q
         54nMAgS3lrp0+GVY1OUWdMqEtkn0K7DiEfHOy+Doy96I4NGURySXzF7FJh0Rou7ucT+C
         E8Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871743; x=1798476543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqyI1oBP/6+XOOEw92ETacwxaf45uipbUi7lhCpDVHg=;
        b=jULUm45Ro1HBWj9U24Ga3r2VdROQqpGt/yDWbyE68mtqg7pXZknZ2IJFiG+3lLYZhH
         BQcf8PEmNtzBfunrYZGhRuUiOtyETmQ/WHfCvcJQq6uugl8Dsa+hU4aAIItJLZ1ONsNI
         PFAPyP3KXFraJNu8u4A4Hbg6D+Kqsw5WSBm3ZuiLJnYiVM659ux5hEUOQWseJkelQ8ks
         2tPEldQgLMe/cQ6eFqo0FpwzdVwF6J/cFRrCYQAB5G3f/fP/FRlgC4inkFFKq2ymRKSR
         LIvUAl+oOgtdNwCDxZsTwFT4U+bpYxPwIk8t2AGbud8101Ejr4Bh8lBdP/1JPWxmkH7Q
         j7wg==
X-Forwarded-Encrypted: i=1; AL+hErGsZpx34D/TNWIHA1cthZditpvygECFDx7U7VUdFSEupDV5lV/XYh8Hur3whl6wihIE/QeT1aKuNh/SJNGF@vger.kernel.org
X-Gm-Message-State: AB4q+uFyqsPKvFqv6EmhUj3aogXjWPDXt7YCms45ewTcLwrmbAlYjHTr
	j5O8lAwqOwqubxnL5L/fsZsn7ZpsGhsTIqlYDMzpjDAchjAvTL4fxaTnX1NSvFuwf1ftAyoKFC8
	PwhX45mpinUbwln7NCJT1nFXaKgmHTKP0YRzAkOpUlkn4uaVIALq6/joTyl+9zUNsOjS0
X-Gm-Gg: AZFdTZeQjeY4gGmTsnXYKSeGFVK6QgXGJKDCT6NvNPsu8V2hWhzTpFiNISMV1cbPZKH
	o6NieskiXPBYQuZfQZvte/C0oXmeqIDOro/yWd63XMiR7RdryjNc978YSFFvoLVsGjc/drdd+K6
	cyAZ0DiVR/XwkIusP7JuAqi5qj2ZtKATcUSNcJ8hqWnynXQndSo5V9W3ftPrL32M4Wb/qlYBiIJ
	xTnAYFvQeqcpe/5hc5Xg9XyncXJ9CvPwfwvOPVeuWhkzi73c31UGa04wnz86UW3SsvQPWRlEfHA
	19W/HHvBGicFFmtOPTtx8mCuGOxv0b0PXWhlvUg0kSoYgVqLeAQH9GZPEMUOlDeP4ob09oqQZ5i
	wMKqKnjjsxqYL6EgAe8nwwzRC27molosG9Gwi+wl1oIE/CACgaG3gw/dBLRuWEjiR9bV6A/vQJo
	67GwCdhveBq4UBgtkNbw==
X-Received: by 2002:a17:902:e801:b0:2f3:ff05:ad67 with SMTP id d9443c01a7336-2f590d768a4mr65252715ad.30.1797871742585;
        Mon, 21 Dec 2026 08:49:02 -0800 (PST)
X-Received: by 2002:a17:902:e801:b0:2f3:ff05:ad67 with SMTP id d9443c01a7336-2f590d768a4mr65252245ad.30.1797871742045;
        Mon, 21 Dec 2026 08:49:02 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:49:01 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:18:42 +0530
Subject: [PATCH v6 2/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible
 for SA8797P PCIe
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
Message-Id: <20261221-nord-pcie-fw-dt-v6-2-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=1662;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=fVeQroN+SUIPXm5vMLcknVNUIDsZJe9aS+bo9KZ4Zfg=;
 b=4qPTKXvs9Gh8h7q6qZ2zbCbnhLN0/2rj7/tI6LExn2e+2V4aslZcLimiv2hvh3d6bT+1F7+51
 1D7oYyd/lCuC+erXuAYCJC3DIr0ltKKgVjW/gWCEqVFOxPHUll7jqIv
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX/Q4DANQyTmLl
 ijE5fFUwfrLCj/LFjf5OByZ7LHb5FrdoOAJkxqJATh3AQyn7hzPxao5P/L1fMuuNd7LKQ9763Xl
 RP1GGUyVwqbAu0tl8BbgOW4OqR2cj3g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX5swmJIl7ACq/
 cwfUk8gl9fAmWIFZNOCfw5hQkSM7lz0Jw9YtI1BVHsWgRUw7aVW0aqPyVv1OxbIos6/OHLK3MA4
 lDtSACn+JHrc5+PABNj17Lezj58V+JSpobsnnI2vlEMChlWue3uroy6MM/D6bzEZa7rHQ/WFjMy
 QPmRRoBSFJJtX00tGL+a3SSCqKZjqGh4CQzpF8BjkyeprFV07z1qdHUPE64U8PsWJ/cRz0lhmJN
 8L+IF+mKEnxtGwKBKnO4oNipcPChdVrhG/TPxxUXPzl3mYEqnV8yJl8g59JcOzs2EvfGw9h2Esi
 4EZZSZNWVvyLEFn60g/hkgtvpeUhz9eBOlZY3MCNIZo/Tu+FwKYBhOzrhuSYdWDjNytbSy+P6YX
 IWmH0xjsex5uzwTq9o2v7UNm9wi31t6v/J+NZsu38lajB23yH8jdw7PVyUlEGgDQJSSPj1hcHv2
 arUrfqMulastGBVCAfA==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29587f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Zj0FbP3PS4Sgrxg8IU8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: kwFFli8baE_DHFy8eHTKJDn3w_tB4jmc
X-Proofpoint-ORIG-GUID: kwFFli8baE_DHFy8eHTKJDn3w_tB4jmc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210040

SA8797P is the automotive variant of the Nord SoC. Its PCIe root
complex is compatible with the SA8255P PCIe controller, so add
"qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
and reuse the existing binding.

Allow up to three "ranges" entries to accommodate configurations that
expose an I/O window in addition to the non-prefetchable and
prefetchable memory windows.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index fb99741a1e88..36209aaedd31 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,pcie-sa8797p
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,9 +35,9 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8

-- 
2.43.0

