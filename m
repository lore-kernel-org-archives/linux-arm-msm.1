Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329228;
	b=V3NpNTSjjU/J6YQmOKRzcCyleLC3Vnzep3k6j9kKGFX8OevM1+gee5FfZOxep396n75Q
	 iHApEphXakhrhSsNVe9Hixo2YPHypKci9kok0/NZhfr2rZF3gN17qmGHIuzOKqHMMLzxe
	 cFhTUufdkKxw5a1GP36V/Wbh8wlSH95W/n9zWhdcNVdxMqIzC6tAzj80EfoK1e+u5/Hn1
	 UE4rfzKoefyQiJ+q/V6zklCD8tp3dAEYq51CajxZHQ58JvivkJ8M2hMMfOncIDKNi+hMK
	 36UKtR0tBcPe8qmyPw5xAGcELKJNGxc2M2yO0z3Rn1jJUdO279wCifUE/Ol0H8eTfVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oG8s4MjOoIG5OdcmCkGdxBb6XE9Z3F0u46ahKvAco/c=;
	b=iNxK23B6RnYKpuyzqBJxuUFzZp+q4lpD42pReiOlNKS8iX7s5Rw2RQ1Ko3UfiC+gheUX
	 LWiH/SjC7s3KL9K7Ikhs0sr36dqJ1uHUz57DCnGtJ4nhMiW6W1EHZJz/Mu9LQNZCWZqLv
	 coCrygba1qu39pVqCbib/T6k5ehXaLa0kBSxFUbp+kGQS+MA05cyBj3G38DWQzz8bcEaL
	 dGP0j1YbKvCX3BlO29DqUMh8KMS/bWV15q1ruMHZ4qQpQ4XZi5xhNzX2oEG9d41EpX0+r
	 TpQe7dB49ezMt73wDKmILzdbFxGrDkU/CI3m+q5yZthEd5R3XcJb2PHLa2pSDZ836hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nph86viE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SZd8yiZ/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D5D606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D5D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nph86viE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZd8yiZ/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9NOip2763032
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=oG8s4MjOoIG5OdcmCkGdxB
	b6XE9Z3F0u46ahKvAco/c=; b=Nph86viEShWLUY7XQjF1VlY+2hooWXdrAg2sb6
	kbIea/BQhnjViWlGeffDefB+Aonh5cXWffvkYR9M9b7yBLxUyDT6s5tFAtzac+Hv
	oB6ygLRHVC5Hokakc1Ssj24BtOcVZHYjDSxGrR5V1ubu3T3IGXx6SOQ+Ei76x+lO
	FrlhmDP0h+nz0YYNtFZvyDWODT3A6TQDJyB9Gh3jaiBK2BeEcFcojqON/dWTlsBB
	vXEHWU8qwl6YjWyTaVBtdE2N/AsPl8TU8g5O+FhxqDmlnE+PGOsexsX5aEk7K2oY
	x7Ti4ym93y7OrGalDEkf4atbAYbXtxySb89njY3AOvYP4lAA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5saq7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:07:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so131486985a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329226; x=1797934026; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oG8s4MjOoIG5OdcmCkGdxBb6XE9Z3F0u46ahKvAco/c=;
        b=SZd8yiZ/2yk1JBZ/yblUP1xJFJzjsTNmJXQDZ4smDBC9Z6teJkBNCvpctx+2GiYvBY
         hvPlSYP8YIDR6HPYefcZ6RgDO4qWeiMWVzLm0/imNXAVZ6cW0noxhM/JncHO9kmjItXF
         u3MS8T1Cp5k+PszTXP6H/1jjL7UMu9vF1ULepFp1WkEeCVyLQt8S+ySas9meUOwiFVAr
         KGao2+AEZypfmpU8Pz/U4Iu7rzLGDDs1h9FBKIO8MTzxOtj8GRl/Clec6B/fTXj5FDzy
         cTei4bsXIPNS2nyCQhVecqR0Nb6DLJBo9rXAoZE1xI6MKE4T4kzVhLUz6G/oYaGTQvDy
         DxRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329226; x=1797934026;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oG8s4MjOoIG5OdcmCkGdxBb6XE9Z3F0u46ahKvAco/c=;
        b=cRsrQxb7EPyBg4xpj3pA1uAEZUtnl4QJP7H+W7L+tA7Y7WntVUPJiIK4jMOmmLQMcM
         OT7pYxW0V097tq8w/TR9e2TLRI1C+euIW7pX6HX6D/GK6EU9RSjptQHwlLvPIeeEUSXw
         61nuj4CD3IfMU8/lR+Ovnlg0SrAuJMvAPntj8cXwVrMxqmxJlbg94XaItGGcY0zWbE8o
         vdl2A9aQp1xW/2KlNEo3nWlT43YqYDKfOm4YMKLbkcStBScddLCWv335DCr1+aGRp3mu
         mO16O/PZSQLbegmptKF89ChfV4DkJwS8vo+AR1UbOfYecH7+LtBqxze/Lg+P0UlXZpKM
         CzRA==
X-Forwarded-Encrypted: i=1; AL+hErFWbS1ixVnL8RX+KQJF1cONroLyWlMXRSZfchTQY7vDyFIH/iGQpgqRkBCK6IfNA6ddPlVDfD7m26U7bRkt@vger.kernel.org
X-Gm-Message-State: APuU4Z/xmgGCR6YJJONsqyeUEnrGOBF6vx2ZFKnpge7CPyJGXZyYcsRp
	Hk0O3IxzKvsEigdXDbtzYXDfF4ftsWjkmHDkv8VD+I+ouONM4go/mAWOHt5iaCqGd5ewMfQx0qc
	ty1UjXZ7nmp4YID1j15+WNYx2en1Yi4KwB2rcNonYJghJGK7sGErNG0JbjBnq22LOEjp8
X-Gm-Gg: AZFdTZco2UcVMSSHLaj89LtrnxVoRoecZZ9Rrqaa5EW5jTX+1aEX1iwOb41MQMR//4+
	oQI9IG6kOAH34Z6rPq7JShXBVqFy+yeXj0X7H4bJmpjR7Wt0eyMtqg52c8mL+9DwYAXHYSkA7Fr
	pXbpwuGbfOxLW1dkWDoXUT1J98hVekA06KvoP+v8q/l3azbS0LjdRrPP1ZXtNdmAJ5Ph4r2V4rE
	J84pjNU7kpymrtZilmIz/+Cq5KtXI67VxS6MWktKdywIDDSHsPhF+jiTBwBpkQK19MvqMAHo2p7
	gdmHtDEK+sP2/ejqNsa5GfwnZqFpis72e+gfIvrRP4vCNIqakZmYmLt9nfblxEX2B54TzprRxfy
	gDtSUenVlprrRDMQjBnwne5jgJvl/yquVhoGgzTrYBGutnY3gEfX6spoB6LaOUnXi92USNIzwdc
	94Cqhmb32YTLR0ADS2UYC6V8RKwAJNysrzhOHSM2ZVIzWLggHpGMFuFk0=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr1808471485a.34.1797329226210;
        Tue, 15 Dec 2026 02:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr1808465985a.34.1797329225577;
        Tue, 15 Dec 2026 02:07:05 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:05 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v2 0/5] media: qcom: camss: Add support for Nord CAMSS
Date: Tue, 15 Dec 2026 18:06:48 +0800
Message-Id: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADgRIWsC/zXMQQrCMBCF4auUWZuSCca2rryHdJE2iR2wiWY0K
 KV3N1bcDPzD41uAXSLHcKwWSC4TUwwl1K6CcTLh4gTZ0qCkOsgOUYSYrGg7M+gWjbeNhjK9Jef
 ptTHnvvRE/IjpvakZv98/oH9ARiGFknbYo2k8en+KzPX9aa5jnOe6HOjXdf0AIKrfdJ8AAAA=
X-Change-ID: 20260911-nord-89ab581afd75
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=2764;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=eq1Q2N+Q9g/loUMoRSWm68kRfwELPnQYlC7nhc3TRD0=;
 b=TJwyrFkbmNvu4aS4rbM4Uv0zfIRW9b5rMBqw4lOc7t5RG+l+wJjKBzDeg3RYIRahey2nTgffh
 AkutuT4Wq3ZDMWFjOvUxazUWliloDgCOt27kL/j29NMrOm1+YYrA1t8
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX/MY5BWP0AAVe
 FyhIi8k9wqdzrOdG1M24qT9hz16P1KzTWIvU9lmaFnVC8WciHAhWAd3t26i5Z+VdHs3PnzARx6u
 0SbVvS5D0acZcLZLhGdWQocpu1N6HGE=
X-Proofpoint-ORIG-GUID: vBbC4vY6TkWpiJzWL6fzztInwiG-Pp8-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX8oYdI538eYEE
 FwzHaGB3ik/6H/CTv09HDLlUEHNELW+Jkp7ZQw0cLz8fqP8t9XfCWorr4s46v2BPgQWjOTTvbYE
 FhMIxP3UIxQlEAQTj6Xa0Myin+hFHyO4hyfOqsMPFCem8etnCm1yDKhvpmY/BCLGt2s91FGIa48
 FS5LjzTyzQaGADhDMZGR2lFHFNqXUK3JkPCt5VUJaqLUBwISO6v73Nv3IRLYVq5USPb0Hhs/jHZ
 XFo7p3k/9HXmGLRepE7RQfE7AGObx5RajhGC+zTw0+7tocng7wgs9kFPpSsNALd7WwpIhNebUzl
 nKQfxd1iQ9C7BAiso8XdCufzM5y+wjhp8DmLrgXnhwRld7v3RvvJqs2HKGt9x+ZMte5shqecFHS
 ap0g9V4V1ajltCYQC03Ibvqpuf/j+g==
X-Proofpoint-GUID: vBbC4vY6TkWpiJzWL6fzztInwiG-Pp8-
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21114a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oWG7lWK_nZrhxgFQcboA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0
 malwarescore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

Add camera subsystem support for the Qualcomm Nord platform:

- 5 x CSIPHY (v2.5.0)
- 3 x TPG (v2.5.0)
- 3 x CSID + 10 x CSID Lite (CSID 900)
- 3 x VFE + 10 x VFE Lite (VFE 900)

CSID 900 and VFE 900 are added as separate files. They are close to
CSID/VFE 1080, and only RDI0-2 of the full VFE and RDI0-3 of the lite
VFE are exposed, although the full and lite CSIDs have 12 and 8 RDIs.
Consolidating the implementations and using more RDIs are deferred
until the IFE/PIX and multi-stream work has landed, as discussed with
Bryan.

The CSIPHYs are not part of this series. The CSIPHY node was exercised
on nord-rrd with a C-PHY GMSL camera using an out-of-tree PHY driver.
As there is no upstream support for camss cphy yet, this series was tested
with the TPG.

---
Changes in v2:
- Add the DT patch with the CAMSS node, make the CAMSS ports
  required (Krzysztof)
- Drop the gen4 VFE variant, add VFE 900 as a separate file on top of
  the upstream VFE 1080 / addr_update support
- Merge the TPG v2.5.0 support into the Nord patch, the v2.4.0 code
  handles it
- CSID 900: program DT_ID per RDI, drop the unused lane_cnt and the
  anonymous union (Shawn)
- VFE 900: program both CGC override registers, use byte addresses for
  FRAME_INCR (Shawn)
- Set .csid.id for all CSIDs after the upstream index/id split
- Fix the CSID and VFE register sizes
- Binding subject and commit message fixes (Krzysztof)
- Link to v1: https://lore.kernel.org/r/20260915-nord-v1-0-20db41a7f1ff@oss.qualcomm.com

---
Wenmeng Liu (5):
      dt-bindings: media: qcom,nord-camss: Add Nord CAMSS
      media: qcom: camss: csid: Add support for CSID 900
      media: qcom: camss: vfe: Add support for VFE 900
      media: qcom: camss: Add support for Nord
      arm64: dts: qcom: nord: Add CAMSS node

 .../devicetree/bindings/media/qcom,nord-camss.yaml | 394 ++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        |  63 +++
 arch/arm64/boot/dts/qcom/nord.dtsi                 | 146 ++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 drivers/media/platform/qcom/camss/camss-csid-900.c | 428 +++++++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-900.c  | 210 +++++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   1 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 514 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   1 +
 11 files changed, 1761 insertions(+)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260911-nord-89ab581afd75

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

