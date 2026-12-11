Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985837;
	b=JYx2mmshBPOYt8F9MlZTiLEWJxYa3u/yyVRGFbLtiC3c3NmOQXMxejIz09AEoYrjhEUV
	 ToWq+9723OroSf91J0cjb6kDTlx+pCft8ue81hUiC9/3EmrrxnTk7GyNe8Cw2r3Xe4hCe
	 sAwWDWDpZEixSQtv+sgYOVYNzc/1Wsw8aH8FxaKGcmWXxaFWXM5LP5ebYiGyckGUfLREP
	 Wt0F4NYsQkIQcE0b1ZliMvxm7sU/hgrGim/duOtl9sMomCszP2DSKCiF6MKWUYajwiVzI
	 gyRsTCrHZ5jmRlKEgS69+CX5pyIbZ4ZfTlydPZWIuhf440O25PznqE6oCT2E4QhaNMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=;
	b=r8BY1Q1RHf7+4osevU6/XmVrXs7ZUhN4UZZhatxHuaWuUwEsvrHyS4jHxJAzdJSBtsht
	 BRgcnE0JBFkZ6+S3HlbIk0gdr8+ncfbgkf2Dlu5HzeJJMjyi9+NYqm3zztD9hslQp1Spq
	 1NPT2sDA7pEFLvB702FFBBmzMRvduOolAF29s5q0yhRSngN1JVwhqXy3/4sAS45godNad
	 Y+D2y98A8Jujtl3vumh0DVAaqqTfvHUjTrset5R+/EWyS4pHh/yJftzX3rerwxdNgrCcD
	 z7fhSMfQc+zBLsRfWbcUDqFSCOwvHQfXCsOW7q8PRx1rFLcieVAw3Hx3qBw7aql6UZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT1PZQx3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xa7clHgC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEB1606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEB1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT1PZQx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xa7clHgC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZOE2956647
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:43:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=; b=eT1PZQx3mJUoeJvM
	8BSWBcQmy1qSwxA3gWG2708lcbcbf27IKKsQB1Esrd9dEOfQfcLrwMa6bZmdRbyc
	ofit+djsUhsHLDDKmVWHc598dyDd5qNAiyQTzD16pnHc6RppHyx+fvyVo6AmRQG6
	lwQEkJN2VnfeWILlrBCEXIPk6RWF5Z1P7RbqptaJtyQpWjhbC+zLm5p8cCmHYBlt
	Ufb6pHf9CVRcGEoZ3WmZSRH8aQc/4056gK6AV+x9mbRteZgmAJwx96iuAG+dU6SJ
	AXmUplpCaIaudYHPxqMWPl2ssQ2TyXQJKqL77iH1drXAS2NwBdw+Hdc7UXllvc9r
	5GCbbg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2mn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:43:55 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so12715595ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985835; x=1797590635; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=;
        b=Xa7clHgCcdTrGFAG8BHNGd25oRXIGdw4L49Cf8RwSeWhs9CULAmuZ6PVj9RCNkoFK2
         JvyDCRcIR/1+MQvZ9MdU3f+C4WxjTo4jIueRPFo70i4J1Vw6X8A0TdCiQQE1VToNRoo3
         EYC5RisP9mpX4CXDnCaMd8lrJohGQq+teBF+Vy/9KK7h/RiLgSjJ8AajDvFmbGvmtP3S
         IxsFM+qb5H+aOQrbt7Xb+Fgov0JY2yZmqgsy5HiELuJMSqRiforxtf45Eaqh5Sh86Zon
         T4O3F1/uNCniqD+AtalZc+6Rg1JCVtby+mu2EBhdg40VLTxg77zYquNoA0MU4duEf6xp
         y87A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985835; x=1797590635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=;
        b=vT8SWXYvTgNEJkak0R2xrLDsuB/nm8Q3Wk/XpXET2Q2d0RbBhATgorJleOaDAbDXY2
         gXqK8t3KRB29kb0YpZI864igM5xY2d4OrMWw3ToMR1htB/Hhb28K2tQIkuRBX0QttGsF
         m6EN78sMg+EQLUGg1Lq1GEKG3cdQygpZLAUdgNgPlOXlNwJ8LN7Hg8f/AgQVo+U4iqOS
         VbtOQakJPrBLt98TNlVFtOsXT0XWo+AREcg1Ea9ZfgSEZ26ioXh0d27gx+NRhoPvuqUy
         ThIo40KcnJSQEuT+x2JGGtEJ6SZIzc4NCa7D5R42J7H+0D/Hwxd67EumAK0yc27MaIMI
         V41A==
X-Forwarded-Encrypted: i=1; AL+hErHMBodT3zm6+0hFMep1B7V65VykiSlJdFziEwktIbHXUW/te94yE9NZiGvzp1Okh49G77AO8zzp1jRU1aXE@vger.kernel.org
X-Gm-Message-State: AB4q+uGjlAK1ItxOLNBNi6NjNkF8DVG++QdBk7dJPPxlbbls0G0ptYOn
	nPATJ1R5lSv9RkcaHmYMFcKn1wk+9QhmutmfvaMKBcpSDU5ZsKKZErD17IZKteJlx4KVMfpc4rP
	B0Ol1nDT8zJRceZtFws+YbEgB1THeJciBR5YiyxEVkMplDWpVtidC1dDYz393qATzPfOs
X-Gm-Gg: AZFdTZeXLWdhwXKSDn0zyZo2AnpgwtIFkCkjHt0R0pqYFE4MO8CE0xSXvjtes9uYUqs
	OII5m5tmhTs9JMiCh4gkgCdJuTBlcQl+3eNFcUuJcQHBMB2X9UvCD1NOOBxGL/woX4zvnv0Arxm
	TEWNONH/Gok7HTDDSmrKWtA4YMpFlX39VsXx9bcqgkglq4910KDDWJazX2YoFpY6xxc+t1xmQip
	5nJxD9xRDbvQOrxdVY0DcxaYS2h6oucftOLGUXbweMeYay56VFgaZt/YiXxAbcPRNviLThecrXr
	IH8vs4gyRrp2x4ZiK4A7duHd54OW8SatAaCrhu/3Lh+LZNkuvnZkFHTnRJuO78TKrUvVq9OdLAI
	Jq9QNhH3m2wTD7J2jy4w7icX2gtT95NYdM2JcH+Ch1Sqys/IKit7YTDZqwMDCEJXTdL+lEXTmHP
	8l8McwXS+WP6fyeSLy5Q==
X-Received: by 2002:a17:903:3848:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f47ba110bcmr25374015ad.49.1796985834538;
        Fri, 11 Dec 2026 02:43:54 -0800 (PST)
X-Received: by 2002:a17:903:3848:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f47ba110bcmr25373865ad.49.1796985834051;
        Fri, 11 Dec 2026 02:43:54 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab420sm14648575ad.61.2026.12.11.02.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:43:53 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:13:14 +0530
Subject: [PATCH v4 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible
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
Message-Id: <20261211-nord-pcie-fw-dt-v4-1-f32bd46fb9dd@oss.qualcomm.com>
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
In-Reply-To: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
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
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796985823; l=1980;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=AIOaMmOJKWn24CAm4okAA2ZNknM5f77z85Fryyv96wo=;
 b=xAtXKvDHwo4Q0czKzyI6kNVdNxew/65yUc8InZvza3WnPfjziqdksqr9jU8hXkGExNg5eXozi
 XHY/+kOVT75DmAJKLPdC2X3zF1j/E9XxjRQDxQTWubLyICOcBXxDc85
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXyHHZfXdxKmhj
 fzxPradmD9dCU9Un3EFQIybNPloESe04PSO/cJQ1OYFG9NhuVFbaTHaUwxl34NFgQOXpTVPp9YO
 JOSj5/W5MP+Bbw2x8Ch4UyGREeexLbaoJWtJA25Q1689GTljD4zTSXPegCPBn5yBpXMdKxTxdD0
 X72+x31tPmr5HCgV4n+lRIYKP7F8B2GQGa5vBscZxBeWqF5AEOBKSNV6qo4hr1P2nqWVerQikvK
 3zLKj9VFSjWsERJKoftC68vc5BLSMI0SfPMwJG6fOB0q4uMGYZ3a4QbvLzVOdNh53DVBhl99xPQ
 jKo6m+Z7siK3q8I7Ik3HPO6vdDtuQkLnCVardNTUZiOKcbnqeZaGwqQXC2mn1YAxvtRRsL07L+F
 vmNS7Tp8WydrgHZeJx9bdPrScvpovRYagpHxjvdcQPNAdf+f9Ul8AdSr06p3WWgJKejKmbu3V8G
 1hLWr8QI59NRI/0pORA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd3eb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pd0W6xRISBH4gPkmY2YA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: GeMGVdnmmerXNKW72WOjUjz4CXMx9AUs
X-Proofpoint-GUID: GeMGVdnmmerXNKW72WOjUjz4CXMx9AUs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX3WA2Ud+9AI8A
 LXFvggVSqgA/fmEFgHPxAcyY60c/0ypXa7XEAddIdFf7oeyO3/rQMnnONvUUOGxiQO3yFps5rTX
 2Q7a98EAchKGt2E41gODv0AoSQ4Oj8Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

SA8797P is the automotive variant of the Nord SoC. Its PCIe root
complex is compatible with the SA8255P PCIe controller, so add
"qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
and reuse the existing binding.

Allow up to three "ranges" entries to accommodate configurations that
expose an I/O window in addition to the non-prefetchable and
prefetchable memory windows.

Allow an optional ninth "global" interrupt in addition to the existing
MSI interrupts.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..36209aaedd31 100644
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
@@ -30,15 +35,16 @@ properties:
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
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +54,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

