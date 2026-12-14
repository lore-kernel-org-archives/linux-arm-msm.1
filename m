Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260339;
	b=tX17CS6H65JNJ9zRCsz4i4qs8OOK4V+MMYUZOhYeOxIlsnFYgpezXRAtaxKnXUy3brrq
	 O6jOLDCmijTq+XwjAG0vnG3LcA3RzJux79sSXHldGC2CWXLtUz/sVlnyWSN6kWMCchckz
	 atuNsGPB4Cm7IcbugOGfx19DWoe/pCPhcoCkItMp1tDTmilLE4jPQdNOiAx7ijx/Qks7+
	 3EqV8U98yH1+7CDdjX+nYHm6fxIJ646HwQa5pQYPu2RZmn2r1WCMI9MiXr/Ln7n9Tub0/
	 8BD7R73Zc9LFQc8Nfzd9AFvQpWFX0zmeC+3mftxJ3M5GTd59IQL3KAup93LrihkANIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
	b=CifMAZx5JidWs0hLBxJH9yUswHcEJkyFsIVB2b5DVJ12M7ow+zC2VS5KsPLjUDWju99D
	 BUrNEQg7UKqlzXLFnhw1rvq+OH89i5dtwVSUQHerbj6ZOJ1WVkRfRS2SHVigAkjJx8aN0
	 N6gY/vz1LjhEnnnMUbdzwnvfZy3R1Q0FgiPIyA5VUYpJERD3y8ly/tqCI3Fcz8HPw2btQ
	 WOyy1retymeH4mNOFzdWx10xws90kRmUEoonY2jpEUWpLlBAPMoV/mP5o+u1MXOgcXuHH
	 pRWWnwh1p0cUwi7tKj4/ca0kIDOx0QQf6zz5iS8QwAygLXjJqwMG714MOGQThlRmKvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRP1c97h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bx2Sc35H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787C6606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787C6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRP1c97h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bx2Sc35H
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk1GD1919682
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:58:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=; b=TRP1c97hEfgaIrtZ
	k5BVNHEtR2WxQrlyR/dRsHd97q2OQC9E9e9GdCOqS9r/cI/DNs2+IMcdHZOavXV5
	9BPK88fPg6OlGDDqem9i1g/Nzu9rxhajJosCtCZ5zA3GWEDXrO7HgqJW2PVVMYIl
	p1QYChBrdazfQrGfFc7bp2rb+zezrA4y2ZyyMrExUyiw4G4BuyZQfuKCWz9tgCpv
	AbpWlANB0B9N8rxAe3OUE5Z5+Aqrb5lknwMgRaXiMMz7IfDcp4V8jhUCd9IMyBrX
	f4VFCElpMKzHUuAGS2B2xk1DdvYlLkgYEWVoBHEvSLVtJpRNNoyofP4q9cok8HxP
	NZrB+A==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje9892xr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:58:57 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1dd962a3eso663915a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260337; x=1797865137; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=Bx2Sc35HWfcsc3Q4UpUG2MO8UOK94r/xNjR8FASIxpxZobnP2hM5wfH6+DVoTVSGJS
         jwxXZ5QdIle0AYwE/9PYer7SDq0Xyt8HI5AvwqhvH37tOqJfDK+Sqbyo7mvhzU8KajQw
         jQVv1/x45HRicyr/mOMEqdMNkED1bvLiBCXB8Mk4qb01aKxTBwHftl3V6TP16NACRkLo
         4nyPvcOIKMUpscwGkNUCmGNYkbJnozRjH/YY3rJOxv5+omCraudEJ2TgA7G15d9zUPlc
         wh/v55l9Ae6SbwFvhJ8yRljFLWQAH0QSU75Ac5QjOPljysU9yU5zHOMR5PCTMLnJKQlZ
         R9nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260337; x=1797865137;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=gDPu5e36bMPXd8q/2LleQTz9CB2W4miViWmuCH13bnbsya/xTGlFa2OXy6uHHQPMXn
         TSXdgyE1Ga6aFh5RAbKVdIcdEaOoNzPm1iIzBp3E997m5USE3IDSb9XaOZWBYhBV42v5
         cEFyBtpwCLPsUMKkrUy7CjX1u9pTp+/aS1vfYHIUlqDoN62Hdo17R/LH183XKOMI8nMi
         58Sc6E1MaU8zpXWXYXQAklWPoz1eOf7WprHL1I8TyBMnlTHAUrGUZsvGjJ7RSktmNbtQ
         hJJFIUk4wUZjmfySGi5b3OGLAOmEZr2UgacFXuLXGhvMbK2aH4cV0kjBYXRnNNcGUVmv
         LLIw==
X-Forwarded-Encrypted: i=1; AL+hErEHee6P1rzrPodVIHIJobxyS3ZEID2ZEqz5WQJkEpUH9F1MMIi2KR6HMw40Ky+DgkF8OyHQ+cMFeV5FWDLc@vger.kernel.org
X-Gm-Message-State: AB4q+uFMxnGZXpiVkLpgF0Wust+RWNBiPcEUJ/ifO9h3yr62Y9aX+93z
	lZS5HAgSh4SLGrYH+Q/Y55tgBo05XJxDWhBcQK6eIrUUMN410QQi+130nbV5c2EEryRBH91pAn3
	8yTwJX0GDqi5vY8AooPlkzI7Z2NxEp/qNXGtd2BvrihIpbD9axN1VI6bYrw4JDocraz0N
X-Gm-Gg: AZFdTZe/A+FZoTPSICQ0l+Kyir21KfFiQWyMtg2zI6FqoOACTDmKdR7U1VShkp+FAK8
	wcH7gXccC5DvDUldu87B+XkHOd/I0MxtzAiYqeHHvhUOLHAY5rdp2y6niomPmjUg3NL8XAAgbcR
	EDtO3TSuaepYSE6pAijbLf1Pmw2u5/Zo+SnzmhXncnm3p4PhM0m8smvksGhJvOzgMJHKNYv8sHG
	07cr56TZGnfdPb1r+couJKlTRd0cWGMyJoVp3iDe707+drB0KUYBc4iaR1FsWb7uMJn7yY+08l8
	q8OK4mLalIkI9iyoKIwuVXllLVHFmRrW1tUoF0DX0k18AbNw27EHb01Cq27N/oZDg7L7ih2S8xt
	1K7HwZs+lndYDJhvuoRK2THP12mt7IVhPtfIcCBtb7Y0/kNkf9+4dxXUi36oHe1g0Nl9itWeJGf
	Jdxqwy5KJ2ym8zlD2TQeMd/r3pXF/oeJVh
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961160a91.32.1797260336886;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961141a91.32.1797260336412;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:33 +0800
Subject: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260236; l=2833;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=AY9n6Si+XRz7CE1qb+zV3ZhcdOU9RLJ7dL6t999LmTQ=;
 b=kqnaOV6QStrfVAUWc/GvRwaMLV4wBvZtMGpsxH++FoD95cKsHQjPgPBXos9ld7rRVE5yV46bB
 GP1mcIRG28DDUOXn2Zu3rTS/S/C+vaF+ymHpCO4cbCpeAdCnp3Cvy7E
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b200431 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=WeSgxEC_AlvYBYuHqRYA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: 2Bp36RAdpWug6XmmEsZR3gfYiIxiu9_8
X-Proofpoint-ORIG-GUID: 2Bp36RAdpWug6XmmEsZR3gfYiIxiu9_8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8b16x92xOMBz
 261RC/HYruo2ofpmvOtKAPS8YBxmQxdUt1l9QmoEruu+OWbeg1KdBRuiaX0MuXWug/3el44PJrC
 Gf5O0mY3r4A/68RuuGH3GniFwPQt/dQDYLNJS0SKzoDcpm/8Rq8y6StYvFIw2roRr3C5Medfk/G
 2XWiBljIywb9U11lkPY+y7fhtaQSG5Acvw94l/gWp/55+WRdrOMaJqZzubd6Eu5GamGiWvRQrlm
 y+N5Zf1rMUSbIUHDkqhhTguDs7byZYLmNT7bSA9SBUd4Sz0xsU7BxaqwCoaF1dHNdo4Us6wiYpR
 X4YbTZOL5+e9+aoftXPZ4UrH25cHtiUay/oZr1GDGM1ZaE0b5CqaBIExltp6qaEp/cCkxSj/70t
 Q8qGSsGxfcMdScMXkjh4uoZ+yB3Ge4EEUp19+NJyE1NIm++obXgu/CRtAJd56xCIcZf+I/RaCF/
 n/fJVThoWrw0PTgX89Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXzkhF+sCxqW6k
 hH8A64/wx6J6UDtvT6RZGtcOChnNGbBT9MMpqQwCwReNIii9cpoaiLDkoEN/QaLpej6Rg08Huxm
 51Sgfm2il2KOfFlOBh0dfVPgN0ZcSl4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

The Qualcomm Nord L2 cache has an MMIO register window that hosts an
Arm MPAM MSC, described as a child node of the cache. The generic
'cache' binding does not allow a reg, ranges or child nodes, so add a
Nord-specific schema that extends cache-controller.yaml with these
properties and references arm,mpam-msc.yaml for the MSC child.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 .../bindings/cache/qcom,nord-l2-cache.yaml         | 87 ++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
new file mode 100644
index 000000000000..0b38455e89ec
--- /dev/null
+++ b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
@@ -0,0 +1,87 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/cache/qcom,nord-l2-cache.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord L2 Cache with MPAM
+
+maintainers:
+  - Yin Li <yin.li@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Nord L2 cache can be controlled and monitored by an Arm
+  MPAM Memory System Component (MSC). The MSC is described as a child
+  of the cache it controls, with its register address translated by
+  the cache node's ranges property.
+
+select:
+  properties:
+    compatible:
+      contains:
+        const: qcom,nord-l2-cache
+  required:
+    - compatible
+
+allOf:
+  - $ref: /schemas/cache-controller.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: qcom,nord-l2-cache
+      - const: cache
+
+  reg:
+    maxItems: 1
+    description: MMIO window containing the MSC registers.
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  cache-level:
+    const: 2
+
+  cache-unified: true
+
+  cache-size: true
+
+  msc@0:
+    $ref: /schemas/arm/arm,mpam-msc.yaml#
+
+required:
+  - compatible
+  - reg
+  - ranges
+  - "#address-cells"
+  - "#size-cells"
+  - cache-level
+  - cache-unified
+  - msc@0
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    cache@19870000 {
+        compatible = "qcom,nord-l2-cache", "cache";
+        reg = <0x19870000 0x2000>;
+        ranges = <0x0 0x19870000 0x2000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        cache-level = <2>;
+        cache-unified;
+        cache-size = <0xc00000>;
+
+        msc@0 {
+            compatible = "arm,mpam-msc";
+            reg = <0x0 0x2000>;
+            arm,not-ready-us = <1>;
+        };
+    };
+...

-- 
2.34.1

