Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016336;
	b=G0LjMf+SYbFrmOSzDR48VOatpDMBtYppl2UAl9lJ/eVBy+TKljUxqRt4bcZJZkJyiYRo
	 jYdiRmqBDkHm8dUp5rXgc7ztyETeIAOkhswasdkUYpV66m1nVwDBslaX8wqOSbSnGFkmF
	 pwdgBeVB1kmZFJ8SLwo3u3lV5SFBfyQEth5X/VYeapdEMHATRMLG7vKinXSrmgJjPJ/xe
	 NTNKnszjr5/e1u/gKG0En62M/KsujuAoOSCDQhF3NeB4kCSB7hA2VqlzEHTo74oH10z8l
	 X5wuYggJHt+5QF/DneSZcqRmFtskgsh9qI6I9UeajQRaTKJCtSOBVX473F3FcOTTtKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
	b=D6K9WatW2lQXUDXvfKLAVZSU0CcPfMXRTX1ZPY76x8D6QqQe6fJIjy4MrRAesvVVsjw8
	 sGgBCF7Tu/Z4c1Hl+S3BGqGAJJanGkeeDQ1iqp+AMbm7J5SxKUroTmxsxBXYID/iFT7/U
	 9EpVXoNP3/CjJPR49RxDeqFFLITNSjytc7ICZwV64NKRRi6JMdlC/enOuVJH/6AQ/J27t
	 UMV7p0aanvWOsSaRh+Eu0zjk1ojl8jIrZr64IxWYrD9ICfAkuLQExFtDNqlROGksZ6nI1
	 oTWBz0RafLjQy8SO71VCjjWDhTo91AdSAeldl5NVC9OHu8HVMYx/C+Hv+/nvzUlbxAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NhLrq/cN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kA49RlW+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BAA606A681
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3BAA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhLrq/cN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kA49RlW+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pIjK1864286
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=; b=NhLrq/cNvQvT1DVL
	qLiP/Om3AIQQJNm8UyS5brg1cVagyjujyDVffs8DW4fwKhuEfAG5awmRfOT0mdlH
	N4C6otpGFjwdLm45LL2LlQko8yD2rbWv3aS3wi5tJYuw8xnZ+q0izSVBJM0bk0de
	6hUHH11rihtlSL0pORYqtNEIaW3HONzQ1C3btWeT/aW5SzLEYvtYIe8ulfQjSC4h
	aQd9VV3z+qgm/GfXkAYSqkelgTpP8PNNwpzE+Gv7rhdWaiYkq57nVNGI3nhHCDu9
	pbBzIYgjrRwt4EJdR1RYXEsQ0juGaKiJXsRAUoi15kE0Xb2xYEI2mHFKYSEU2lW0
	8iCXFg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bga82v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:58:54 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f51aeea895so24041885ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016334; x=1798621134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
        b=kA49RlW+8EZkGcT+EL2qHzgstcAaTyq3cJndx3s/5InoOFeKB0Y50mjfAa++ydXsZu
         JyPBuGWNDE1F9SP+7ggGCDblOL7KF9mY/gC8Fq0P3UMuP5rYRDKcAcTKR01Ke2XP7lHW
         bO/Y0t1gONLf/tFhBI813U/n3dr95Dg+GjatWg4i8Y5iaNGMwcruTb6b3fEgTcDQJokb
         BCQnWIHyc/UKjWUOajAXcW0S5kzqFk47oyX7Wl6JvqlpDEp+4/46jg/vuxYJBIqTzTfN
         6RIx/uXcTLig2RpuX+/oweSujHb1v/qpBkXpTaKcQ3ovppr4ddUEM/3r4tzYrQD2zr/T
         tf1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016334; x=1798621134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
        b=Jbz6dUdyfuFFu+CoCXKFWlnr/PPZ6MJy8ntp35DQDVQ5K3Cyuizd7FRdGBg7Col5cx
         Q6nqSwB5GruewoZyj8ExInJxOntKiKToQ8e0abmKooDmCBVm2hKl8r6ljaykiNPa6gKT
         VrtxWYq072nzT+Ixc4Rfw+1rf1n0qpW26B57D/qsuSMmUeGKryiKrKYO57AKuQ8D7+XH
         eSMY1V2vyz+seEG59nIYSgExrKAQDvIG84qOzQpqCJ0mcFNvNMV+koETfUtp92HLY549
         aJ8sGfEBHlZZHNl+rRxBJiD3KUvi58T3XusnmPY0ewl0EhxY57xIfBAxF3upOElF8Ea0
         EIkA==
X-Forwarded-Encrypted: i=1; AL+hErHOPILf+0nz0OTWo8v95GGWQM91hQ0cN+llTD3TrG1Z6ojMj4EvqcqAshxMkWbT5QjMMyWPNWPedHht7DIb@vger.kernel.org
X-Gm-Message-State: AB4q+uHkcjoMXp5VKQCPoRj9Im1pJzDyPL1DugFfm2ehXitU+MMM4/EO
	nj98xVMGViVvcC9qiA/PmbGbhiYg0eY4q4cs4kGQhiBq38pQjFdxgGVbxDTx+80hVUNJZMMpD4K
	uad7CryDQnK1iTlOhEQd6vOHNL0gjE2Zs7y0G5g+CTIKXDt2jCUe3b8wCtRvD/elDHwzi
X-Gm-Gg: AZFdTZcKOf1TOKaeXPJ+5y1QYZNEavwgOuCXPNZvcsHAftDLseeM/ONsnywPjnief5G
	K0UbT/pDBzhaNS7PhuEFi+pTYdXv/fkD/n45j7B1wPfQInutACZKwaEqFIDT9ce0Kyfc1vzQi32
	U6ayD783nN0bnggaKrQb/8/Ba/DoDFLwFnHWY2ws3Ztvo2RN2Nt52QC5RWYuS6rSVJ2V2U445MK
	WkxAiyNtyQBEt+SWhxOBulcTG8mlfDIZuNTruUcHYaFGJFnLUP+7PV/KpTSS1hywOGez15jiosU
	yvdUUTm9hIplzeWUtRGHrPMMWrnIlBIsY7/aJNaLt6ItZq197X92wFj6vZF9uvgIBetSgml2Qd2
	z9lrALINk1UGn1bmm4Kh8BadFMTXMTAMfYlBe2hLZbd0IL62ubKyOWwRFQzbohEm664yHTG3TLJ
	Q1+ggO2/RLl50IfNYe5LJjIyCmcxw4uYMTtoBZLOk2pTdISf1Ufg==
X-Received: by 2002:a17:903:1a4e:b0:2f7:5ef3:ea5b with SMTP id d9443c01a7336-2f7722ff9d7mr41301515ad.16.1798016333682;
        Wed, 23 Dec 2026 00:58:53 -0800 (PST)
X-Received: by 2002:a17:903:1a4e:b0:2f7:5ef3:ea5b with SMTP id d9443c01a7336-2f7722ff9d7mr41301325ad.16.1798016333213;
        Wed, 23 Dec 2026 00:58:53 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:58:52 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:03 +0800
Subject: [PATCH 2/9] dt-bindings: sram: Allow dump-table subnode in
 mmio-sram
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
Message-Id: <20261223-memory_dump-v1-2-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=2305;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=QAHqdj1aTquMZITrwxW5ahiZm8pnWiTnFn6ruK0qK00=;
 b=YlVXEPmwubjfno+tYWbTItb7TMDnFDpk2S4q+/BmcxE2BWhHIZYiWQdN2fE4sZ245YSa3dPOb
 GcSOK0Hnn/sBdAE5yxivdQNS7OLfZTgJtDEMnC30csBSx1eEK8mp51C
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-ORIG-GUID: 8h6GDUEaVvl3lWbF95fcw8ETYfSntIrv
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b8d4e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=fSIXLigcwU7_OGwIagAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 8h6GDUEaVvl3lWbF95fcw8ETYfSntIrv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX0L6PgoOMo/8M
 PLUpo6Bl2LEPot6oZ9xPAMAD3KTD6TndJs1xaFiU63LZ+2vMZqzJj66yDoECtWC5dgbUAa0Xe75
 x76GSD7LVHMCzrvxJmKt8yZyOz+vf8Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX6dbnGVpRWo0d
 dToT8lkvRhB8auBvwmmqDNzLqW9+vvULW9PDiy+9oiSY5RF9CctNQ50S8hMRtyHgTgDI0O8OBR1
 7HaNjUrwXN9wWprnrtOQpHWHDSuDQR7SynEaLxKHhO2r+OhPpnRUDkCHgIAi6evfYGhGQxG2n5U
 2/nbhGunEwK7Atk02TM3VOJzt/tcxY9LSp+O2702UV1U4aoinbLcaBz+VcEnMTGyhsknWebyUby
 qeuIEU8Uuj6EUDbhf3LD63NVQ7PPWjQjSt09Ny3QA8Y87r0X219+9r7gLPXMR/prN5QZmPgM8nr
 Izj2NLzumdNx70t7avplO5F3SbZ+b1nfnE3wEQNZP3uzz22U1uHdozEbyCgcNSs1lzOQm/OaH5x
 a8wdcHFCwRaZXam8zwgo+s8xKSUB6j+kgPT8Q987Rsub/NGYC4DDQnyLV4iIQXKJ9B7AW6nnCt1
 UtQpRrZ1CYRCBirpY/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

The generic mmio-sram child node schema only accepts a fixed
list of compatibles and a single reg range. The Qualcomm dump
table node introduced in qcom,dump-table.yaml needs two reg
entries, one for the table base address and one for its total
size.

Add the qcom,dump-table-48 and qcom,dump-table-56 fallback
compatibles to the list of allowed child compatibles, and allow
up to two reg entries. When one of these compatibles is present,
validate the node against qcom,dump-table.yaml, which constrains
reg to exactly the two entries. All other child nodes keep the
existing limit of one reg entry.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sram/sram.yaml | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sram/sram.yaml b/Documentation/devicetree/bindings/sram/sram.yaml
index b09a70b3d576..416156c9c1fc 100644
--- a/Documentation/devicetree/bindings/sram/sram.yaml
+++ b/Documentation/devicetree/bindings/sram/sram.yaml
@@ -101,6 +101,8 @@ patternProperties:
             - arm,juno-scp-shmem
             - arm,scmi-shmem
             - arm,scp-shmem
+            - qcom,dump-table-48
+            - qcom,dump-table-56
             - qcom,pil-reloc-info
             - renesas,smp-sram
             - rockchip,rk3066-smp-sram
@@ -112,7 +114,8 @@ patternProperties:
       reg:
         description:
           IO mem address range, relative to the SRAM range.
-        maxItems: 1
+        minItems: 1
+        maxItems: 2
 
       reg-io-width:
         description:
@@ -149,6 +152,23 @@ patternProperties:
     required:
       - reg
 
+    allOf:
+      - if:
+          properties:
+            compatible:
+              contains:
+                enum:
+                  - qcom,dump-table-48
+                  - qcom,dump-table-56
+          required:
+            - compatible
+        then:
+          $ref: /schemas/soc/qcom/qcom,dump-table.yaml#
+        else:
+          properties:
+            reg:
+              maxItems: 1
+
     additionalProperties: false
 
 required:

-- 
2.43.0

