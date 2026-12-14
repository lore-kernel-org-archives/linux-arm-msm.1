Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253897;
	b=D3zqJ1NZ09ts3wpI79vis3XyrKMIW1Wx+endWR796A30JN9n7cD6fduaez0IQZH28dNS
	 xmPgLHdbYAtR2Twfl7lxoknEJsfKdTK65TBxgPgi/yXvypOR4OKGJ/zW6DQiFNGWLlVYl
	 ZbZSsOPYaU2GE0OzYksUNv4fdxPuM2qWSJe8NTfLmJPOT8XOMlPkAi2bJ9TfeSo2Rc4Bv
	 H+i8d+OS34BaESNYgvpt3jT72cmXPdW9cmrQUj7gfmCSWyKwPabWofWijvlSHg+s3lI3b
	 M3fSd70p43Ja8Zg4HVTOZ9QNDv8+eBgXokdVuIkQwRT6zpluJP8sReQVtXXQACVbpIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=er+uubF5AbmHEDO6lKo8t9U9+bMsV+jpj1Uy8WJPlH8=;
	b=GEuQsjB1KQ596ccu5/dzTjrBHDJcmgEp6NPt8lfIueO08NZ2PUNWeSMmree71rQx3REM
	 yQ9WrBYOohH77hY7wsrOUWISIuyEFI4DXtNQYkekpW4nwMQlGZlk4oyJVBmwrv8SlRFzd
	 IqnaA2IWUvfl4AG9FG8dTsnFFHLLTJAYm6RtIKnJoafvfz/Uxpu9SnVA6xWvIc8Z8oV3I
	 yOmsaPvJfxDdRbqrkIM79yp0uOzCEN8o0gJ3/YaV3p7asaM7kPCalck60nRUbSTrsSjzf
	 WEHs3YtPZYxgOZMrYbztcU2qfAlM8IuDJT2BjoC2JV55mS9NbPY2e2IoHs+QOWHUOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWelJ06o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYL252Lv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A33606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A33606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWelJ06o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYL252Lv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BECoFYG2989136
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:11:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=er+uubF5AbmHEDO6lKo8t9
	U9+bMsV+jpj1Uy8WJPlH8=; b=NWelJ06oVZBTg3dTnIOKSr5DbnzF4sn6Hn0Gmm
	96ryp6NYCiRONvx27jggSS0pVOS7Zx8XqGYmCq7mWaypEuSVcYIYUxyHlIZtLpIV
	Aal9ynrKrmtGzfCHPi8lDJsrcgjzZBD7UeQokeMxP9r4AZfwfAMUeQRG0kXbezJv
	3Cr469Ndf8Fuvpo9+1pC2NQdEOMvVxRXYAfTVAhCDyBg8yn+ARzDT1IMB1colSL9
	Vu0kHFJO6S0pv4D1L9RRaWb1au9pkKBiG369lGnr9c4SnfSX7L8eB4Xq0WePl0y6
	XzUEumQIcVm7CDhg9pZuj6l9PaTlqGrOKqvGREBsbQe3imEw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfg26r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:11:35 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05c68629cso22023985ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253894; x=1797858694; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=er+uubF5AbmHEDO6lKo8t9U9+bMsV+jpj1Uy8WJPlH8=;
        b=hYL252LvpbzeB3+/sU2w91dgw+eL1SvQWuNOHVMemBPgDA2NSavYLQ6oBffK4l3OAo
         1EdUD7eg8E1RSkiaS9Pbm4fvPYQYnm30vbG0OkNZ9tInI+fWCQXh9PuCTv1uv9nl5BHA
         i+/1LTx9LCKUi8izTHuXLNBlc8ysP92MeyUB6wFHuW2kPcprkydnicwM+/O9xbyJj/Ti
         LExVbQpg0Uzq2S5sUKMEiA04kKYUu/fm0+GqWXo5/8VUR5boxUe2YKjkrSjmxXBzUa6Z
         vREx/C9Gp3Y0EdGcMgWTpj1VxxHMJwivkfDK2p10qLLJuLPvMB6yFvEPHu3qbXD9xHsC
         WMSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253894; x=1797858694;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=er+uubF5AbmHEDO6lKo8t9U9+bMsV+jpj1Uy8WJPlH8=;
        b=hiLLqNc2Flu0Fbwhie+hcDy3g/sVq4G2asRGQ8AtBcxL3affUkuNZ71bYhSywfW9lB
         VeiWaVEQLa1NqHUmOSmIb3dmGQHDWGxK2bJe7VSg285dWY0YqzHN8J0IgTVummdHdbHy
         fL5/JzWnUpl8KkV3ZP9HMtEzybyFmer2Kl+FFKZRDz0LYBOBvJkycl8rx/a+oMWeayIp
         b0lkV0DxfmB3gddviq3X73Lnwlxd5dfaaeXVAQ78A5ysr/6SCJsm7/HCE6hYCYiMbEug
         qqNeoM8Plbh1bxPVWZMOsCMu7nBaj3ASW3qH6HG8K3Ntkr+rznv0eMBI3i7LaQL8sUzK
         VJ1A==
X-Forwarded-Encrypted: i=1; AL+hErFFsH09gYFqC+PPHeThV6eN5n+aNSDJVp4cof27O9ldVl4yoz8IwleEmhEY85tWdZK+rhrnrbrgr1DWDLSW@vger.kernel.org
X-Gm-Message-State: AB4q+uEbrZ1yshYwLuQ0ZicTYBqn37jYhHhGWcIzs6KCVKsSkYDYIsXe
	XmuA+VIDvktVkEw5DCN2psbExw2UiISQnljCtMDS8JMxKVc45vZZeKKv0pDxmTz9iXW2kaA+cgs
	sPgAWgNKzPc37sHXHGKfrUGhTGPgJTa8248hxdm4NiLZLZTJR03/pNFCXQLIY9+Hidj4B
X-Gm-Gg: AZFdTZccPfrR/NzzZwUnM1XEre2r5CIHWsD06LZjjcYjrls8YA2CNNvh+mRUzN5aq3p
	d94RI8ldAKtPUjYowOWu6PzsD8NZxaPtI1hSwx5mxgHe9Gq9yvXA+a+8b+vCSL7Jb0QtkLBAeRk
	Y7FKI5EImnXY31DxJGSMU4lNfto9LUpjvE5tnEUOFOeb7vGQtasnN3xI7Ej1YECdSGcewZs+/IA
	AmpLBpTnSu1wLF26Ykpilf9J+nYXhPnqvJzjx75CXzpkt139chWwbPfZq+HGQafwbj042OajbK+
	ROajqbpnHgL254M/gQMGeom86yysE/lW0QoKYwjkHrrhHaynA/U3kJpsT65DHZ0xNGGS2P8EFPO
	siw8SImzanXKbhtammSYbucXcWJVOKqr9MkbNeParyUBSIVZLyF1T9r/ydcdS6HgqENhVuB07K9
	YAPTEHimzt+N1/YX0YUSt86AT07epo6E559bXMIunyq7ifWP3hjJocu0y3znn0Ug==
X-Received: by 2002:a17:902:e386:b0:2f0:25ea:8faf with SMTP id d9443c01a7336-2f4a93dfab3mr37768325ad.36.1797253894051;
        Mon, 14 Dec 2026 05:11:34 -0800 (PST)
X-Received: by 2002:a17:902:e386:b0:2f0:25ea:8faf with SMTP id d9443c01a7336-2f4a93dfab3mr37768035ad.36.1797253893499;
        Mon, 14 Dec 2026 05:11:33 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm44648095ad.74.2026.12.14.05.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:11:32 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Subject: [PATCH v5 0/4] Add Glymur OOBMSS support
Date: Mon, 14 Dec 2026 18:40:58 +0530
Message-Id: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOLqH2sC/3XRyW7DIBAG4FexOBeL1UtOfY+qsljGCVUcHLDdR
 lHevWAfGqnOBWnQ8P0w3FGE4CCiQ3FHARYXnb+kQr4VyJzU5QjY2VQjRlhFWsax9xrHeRx9mPD
 xfBvmgFXbCqkkZ402KB0cA/TuZ0U/Prc6zvoLzJSl3HFycfLhtqYuNPetAZSQdi9goZjgtjKm6
 XtjwPJ3H2N5ndXZ+GEo04JyzsKeJCp3JZakmkrBZS+ZtfULif9JlDa7Ek8SM9r2wEhjZfVCEk8
 Sq3YlkSRlBRhprdBE7UiPbYwBrnP6ommbLRogRrV+0aHYXs0Y1gJf05luVLGzk+767y7AGVSEP
 EeKbctsIxSRUoj/SSlH59a84aZDsdSlwMHwdIXHL1VzumotAgAA
X-Change-ID: 20260923-oob-support-glymur-a9945a5328bc
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253889; l=5066;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=dIXD1VTYG8cUJvcoO6ceHGCe0SnCaHxue7k0nGdPMNU=;
 b=vMzKpejjOb2PACsY/LnS75IGj+nZ4G/gEv3cPQ7n0rI2EJ6Sj/W7+03hbUSBqexY0ZlgAS38t
 nqNGPd1usL/Ay+h86ExD4jYf0U0uoOtnIJZ1atJrJx11L9tuPzdgsD9
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-GUID: V5waT0DWDbq2smFNjZT78Sk0bpoLYQ_E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX1HbIRjLJOIq2
 D9gWIe+qzHKcBFp9Zhh4ATkduQToXOcG7IJrZVtO82olnXOs3hm1cSFSijwOL+hrazaESOLoGkV
 wkcsrs2dtnuM9eyMYQMaxiAoEIZFnz2l5RMQywxINKXfo9OhfvO0PhLvaQ5Zot8BPLvNJjy/k8l
 DOKSTw7a28Y7JzxIOXmh9lVFEmNino5DN00UdeFT5g125j0CKkO9xAlhfn6EfbsVEZfq7gFWCXX
 djo2GHFGppfTwbYzCXO8deDYfv19Z1QibBZQFCoZSw51zs00fHOLnT9pRdHuW7iiAfcHhCyK9aD
 u35Z2ph1gLwwlKWzYRxJv/kIVNfJfMpfSOv7RWtD/4fdxmw2CoM8GapJ3HJQj7qYqAL07kaRXnC
 HZMmB8FY5v0DAE6bTWg+BXjyvcCgVF3Ga4Kj1UPYDcIvVUt5AzRQVcP954gQ5QmDxebMz1Vr2Sv
 TKPpYAMEfCQX484pmcg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX3sXMDiYDF3eN
 rEJrRKxOV+JxdF1zc+i1Z/JKMgRJNgyuepClfwsuX4rOnuO8rAkbbB0fzrwYaLJbWieuZtC7stx
 yU4zufyetEGJroXIziWT6bnGkxA2m7Y=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b1feb07 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=cAW_sDYG8GF9HDSd8bgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: V5waT0DWDbq2smFNjZT78Sk0bpoLYQ_E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
processor and consists of two Zephyr subsystems:

+----------------------------------------------------------+
|                         OOBMSS                           |
|                                                          |
|  +------------------------+  +------------------------+  |
|  | OOB-TEE                |  | OOB-Non-Secure         |  |
|  | Primary processor      |  | Auxiliary processor    |  |
|  | Primary image and DTB  |  | Secondary image and DTB|  |
|  +------------------------+  +------------------------+  |
+----------------------------------------------------------+

The primary processor is the Out-of-Band Trusted Execution Environment
(OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
that depends on the primary processor and cannot function independently.

The PAS remoteproc driver currently supports one primary image and its
optional DTB. OOBMSS additionally requires the secondary image and DTB
to be loaded, authenticated, mapped, shut down, and released through
their own PAS identifiers and carveouts.

The series adds the OOBMSS device-tree binding, generic support for
secondary images, Glymur-specific PAS parameters, and coredump support
for PAS remoteprocs with secondary processors.

The OOB diagnostic path also requires Diag Router support in userspace.
The related open-source work is available at:
https://github.com/linux-msm/diag/pull/26

---
Changes in v5:
- Rebase on Anup’s DTB firmware release patch.
- Release primary DTB, secondary image, and secondary DTB firmware after MDT
  loading.
- Release retained firmware handles on startup failure.
- Preserve secondary PAS and secondary-DTB shutdown errors in qcom_pas_stop().
- Restore offset-based range checks and guard secondary-range lookup with
  secondary_pas_id.
- Reuse the secondary firmware handle between parsing and loading, and release
  it if parsing fails.
- Remove the duplicate secondary mapping error log.
- Link to v4: https://patch.msgid.link/20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com

Changes in v4:
- Shut down previously authenticated PASes before unmapping their carveouts.
  skip the image that failed authentication.
- Register secondary dump segments during firmware parsing to prevent
  duplicates on crash recovery, with cleanup on failure.
- Link to v3: https://patch.msgid.link/20261118-oob-support-glymur-v3-0-2cbdfe208d56@oss.qualcomm.com

Changes in v3:
- Release auxiliary firmware after loading and on start failure paths.
- Shut down the secondary firmware and DTB before the primary firmware and DTB.
- Allocate DTB and secondary PAS contexts independently.
- Continue primary coredump collection if secondary mapping fails.
- Register dump segments from firmware images instead of whole
  carveouts.
- Move secondary dump-segment registration from probe to firmware loading.
- Map PAS regions only during collection and unmap them afterward.
- Place the Glymur OOBMSS PAS entry before the Glymur SOCCP entry.
- Add Reviewed-by tags.
- Rebase on v7.4-rc3
- Link to v2: https://patch.msgid.link/20261015-oob-support-glymur-v2-0-715435f52dd7@oss.qualcomm.com

Changes in v2:
- Drop the redundant “binding” from the subject.
- Rename the binding file to match the compatible.
- Remove the IPCC definitions and invocation from the example.
- Make the coredump commit generic for PAS remoteprocs with secondary
  processors.
- Shut down authenticated auxiliary processors before unmapping carveouts
  on start failure.
- Release TrustZone metadata on all MDT load failure paths.
- Assign secondary PAS IDs only when the corresponding firmware names are
  available.
- Keep PAS carveout mappings active while coredump and debugfs trace
  readers access remoteproc memory, avoiding a use-after-unmap race.
- Support coredumps for relocatable PAS firmware.
- Free registered dump segments when removing the remoteproc.
- Move the Glymur OOBMSS PAS parameters patch to the end of the series.
- Link to v1: https://patch.msgid.link/20261009-oob-support-glymur-v1-0-96cc8ffcced3@oss.qualcomm.com

---
Anvesh Jain P (4):
      dt-bindings: remoteproc: qcom: Add Glymur OOBMSS PAS
      remoteproc: qcom: pas: Support secondary images
      remoteproc: qcom: pas: Add coredump support for secondary processors
      remoteproc: qcom: pas: Add Glymur OOBMSS PAS parameters

 .../remoteproc/qcom,glymur-oobmss-pas.yaml         | 154 ++++++++
 drivers/remoteproc/qcom_q6v5_pas.c                 | 386 +++++++++++++++++++--
 2 files changed, 505 insertions(+), 35 deletions(-)
---
base-commit: 19d1b4de6d37bccecc3ad9144d279f1baa405eb1
change-id: 20260923-oob-support-glymur-a9945a5328bc
prerequisite-message-id: 20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com
prerequisite-patch-id: 9b6606b97edaf97849fdea4bdb6519c908539da3

Best regards,
--  
Anvesh Jain P <anvesh.p@oss.qualcomm.com>

