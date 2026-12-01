Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108525;
	b=F+NNr9KjhnW1zEWhru8ZpPwChFqri6Ntuygjvf9onDaQ1jCMY91vOspa0+v5oU61b+3w
	 FpIwbVT8Lp2djSkfoTRM6spDWAC3XKoyNSrs8/OYgqB2lGQaAjJHf4i/0fcD+JZOK5kOS
	 OmEg6SzetsuJf2CUkDK1tEi0HCPLi9wqDD2KVgQQudXpw+wEJgnQ618dccTP9FUUwvDXt
	 YqLxM01YAlKXe207F6EtzVJ8EFexOiOaUlQGqVUqAkMhcpLK/LAzh5i1kW5sWqIGawxk/
	 NUVuYQ3J7ZeGov2SmuiVEC+GAuVkLxPgLKe0zBq2HCxH/SCTvFSqvLOQ5C0a4xm62sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHUhxOBKemM=;
	b=Kd/w+jD0Y7++pMG0OPGAiPzoEXpaJ0TRtVJ6av21eyguHPGixYipaGfwdD0B7Td2Qcrx
	 S3cev7n7dNdwfeXgL0MucI8AuQu0FtRf9YHQIZQ2gpQT/PR7qJCQ4Je7XuYzB+D3cGlwR
	 796VG8icDa7NuP44clBSE2r7Nn9gfesZw6B8F8rv7zjkpsZrx1w5iC3+RF/FXisS0K4Fu
	 /SP8RxNECI+cslT8LqrYmvvs6kTTDRqS0sKwv5bo/gP7/NBJEfUHqG6FW5ah/ZlAkXPTH
	 hyWdNcvfR3xTG/yGXVDtgOoMS7pyxzYzHax5Q6bHuLs+BNFHrtK6wW+D0sOiaWJZbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhnaMStz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DU5RIbe+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA61606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 07:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA61606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhnaMStz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DU5RIbe+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LVkD1946713
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 07:02:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHU
	hxOBKemM=; b=QhnaMStzxw/hJ/brBOf3cuMFFfjK8X9/5vIwIQlVnr08hvMCRmv
	C9AqIL/aRxqJJ71IUzNRWM1iF/ewDfxbS9q43UqPGudy+g/QfKotSd59IM6nKh8s
	9CvKXTfmW/fAKBzvQIeNAPT4yipWBuplHg8/+44/GDFnr9uURn93GbiHWYp+tZWg
	eLqvpUFjxLz63upTgmG+p+HWNYSQrdI6ULG0GxX91ivL6Y8mp5qO1Dkq9ZCKAz6c
	RWVPw7svTCV2jhhpcCRN2ms07QJBkjw7DMHGpShzCaM2vmfi+qD1MzkTATH1TZ4h
	GyRAaGyXAjARNavjmqcq+WcL3O8nfqDLv7w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphu0g8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:02:03 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cde9044a96aso7608030a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 23:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108523; x=1796713323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHUhxOBKemM=;
        b=DU5RIbe+gLrdA0fmj0xBvgwX/yg5O1F/EAYvUhLSnvrSZyL3ZLZOvgw064lby+lFgz
         v3Re6mTA2jkyMdaabdDP4+rMIrzrI1cvPyBqzQAeG7SlzBTUQKZT/BG1YzWiTVejMUud
         UrncmQdg4K2+8k5MXI4S2ppKv9pkoBUb9vmsQnflkk7T2h8UMKaPvm4nsLK25wsuWscx
         diIWNMhNVBznGY6HZvmVDtnLZdQzuMbtjeeW1HLOtBSLuBt4EtXvzOJgTul8lO6PZdCP
         ZwxWibmghPjD2lqk3VlI4TNOmv7K5uZl9kfnp15xOeX8tfTtsRgORC+fvYKAvnpSw/vJ
         5BgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108523; x=1796713323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHUhxOBKemM=;
        b=rvW3I6HPceC3s8hnsZhNoKddZ1DjxJ5O3I10cDBIHsmzlsXXFHuno8nB6n7ipfjU+h
         M85m4HyWDDD/Nl0aLuS7sacPL9HO+qzWSBEVORkWdOCWCEevrA+DxgTLT5xvjaIfsC54
         nZ0w9LUOjxDlbXSNFT+R2wvkX5bJ9/lN7fM6g7myC1MlmG/puC8RhlEIvykZ//11ZFTe
         8wGqjxnCvldxQgWMrpe4k07JlLy/oiBbdPv4u4Y+VHlje95/Q7Y+uPYyPjBFJGljao2H
         zLhttJDLkDjgNtVgVYfWUIOH830ygwQd14dmhFGukB+fkGCEGLWzb9o9aBcIH78oACi+
         qz4g==
X-Forwarded-Encrypted: i=1; AL+hErGxM0/6eLQwiMw191Y+8oBrizPUkZum/jpg0pjRgXdgBZg8xA7GHLUQWatrApIMh+nIgj7D2vYZq1gIKFx5@vger.kernel.org
X-Gm-Message-State: APuU4Z9aJzRkWUqCdP67a48qoQRC9lBxfWKh8/ui5XRechX4ewABt4Oh
	ERwpzjUB16yeIaN9IcbHCE68gjfcLnjbweAvwyr7iMI7dEbY+7bn293x8DjqGjzHOlS26BPaiR/
	pQ6VoyLK11vmw1goNhnhGISljT+SdYagZxNx1w09V+5wXOoM3TAhWqjQGJrZvGtvZhKVj
X-Gm-Gg: AZFdTZepZboeKbOgjr6BIFn6ZEX6VQJS2HlmFMjQLe8Mfy4Q+7CuVagWDd9gCHAVoQ4
	62gnSLgBV8B/44/zIH8mEQuL/51uEcyz/opdQvThhC7d/5kdMEA0ogWPne9NDaLYEePS6Rkp7hP
	n7oz3Zir5DnXpU0uM2TLLRdt+66l9Nilggmicrba6gvWOxYF76f8oVCmXPurp3ZJvhAYaZa9otK
	tF92nVX1U9YImeR3LtgdKW2fDrY6lutJRh/f9qTh7fwBrlzJh7ogsStpWpU37epjR007RN7gADE
	xzb/uuZLlU2rLzPq1hrtTiDEUVlh08Twmwp6KVrWJ30bAdI0npFgf+dvXVCTNSJDEeGVSDA1CIK
	TFx8nRnA1VqSpQ22QuzZ/cU7nzxzb50TEtEsY7Gwd+gs5KfDtJVGCogkQ0UcF4P+tl/6s8JspKS
	8ZbxP2TlgzND2Q4uT4XkzruPbItGPZ1cdY
X-Received: by 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f03f27e77amr343512005ad.55.1796108522292;
        Mon, 30 Nov 2026 23:02:02 -0800 (PST)
X-Received: by 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f03f27e77amr343511775ad.55.1796108521782;
        Mon, 30 Nov 2026 23:02:01 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:01 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
Date: Tue,  1 Dec 2026 15:01:29 +0800
Message-ID: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e70eb cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nb_m-I5v7s2Ff188lIwA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: 56CgVk8tJF4MkPg9FaaLg_9z42ePDyrv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX9MOudTsdpXlR
 r9TvQe9URSP7eOY7lgQXcLvZ7LoTK7BM7jK9k+Hz6nMWOnm4gilxcmOOPLiugzgovCTf7RsC3zV
 DXP8RXv1vtbQ0Ejgzckb4qUPugNn1zQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX8RE3UBvN2Shl
 WzQ7AOTGYiNsJX+6iY1JPgVBJL7mKYp1i53KcBQTr8NRZCCRcQc6+j8ShqL2NH9M9e7cGm/govw
 gQBEGQNAAJdAcjUUfBp0umuMnJnMi5uO4dgaw5sJdRf3GXH/n8157h1dKk8EpMwyP38fsIZH9FT
 vSQNcru5HZ6YXjW0oHmSYg07ByIrCJetw7PAAgnFbA8Z1qhcTulAwC+rsK6yAcBTqJE57DLH0me
 rIY9UacO4aFSb8Sbe0aT6sWw3V5sNeoFIPvsZfPVZUjWVpUtHeeHgIh6XL1JWwed7oyTSFgq9+G
 LsjL8rgZ1Xbd/tF8ZuRMwgtJDhSbhWIvWJvQ/0+9FtL9BuKEliF7nukdHfvDGk+N3bNBlE86Zzj
 VFlR3rUC964RHAakCTQb/4geNhY+v0JkNaQsn7hDrE+gvShf6rByXof/SWBK9zi5G3OoWGMCGHh
 ZpFfjE1rzZvo8CsgQUA==
X-Proofpoint-ORIG-GUID: 56CgVk8tJF4MkPg9FaaLg_9z42ePDyrv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

The HPASS audio subsystem on the Qualcomm Nord SoC has three QDSP6
instances, ADSP0/1/2. They are not independent: ADSP0 owns the resources
the other two need (PLLs, AG_NOC, RSCp, CESTA, THROTTLE, QTMR) and
initializes them as part of its own boot, so ADSP1/ADSP2 can only cold
boot once ADSP0 is up. Their firmware also cannot tolerate one instance
going down on its own -- stopping or restarting a single member leaves
sysmon/glink_ssr notify requests to the siblings timing out, and the
whole cluster unable to recover without manually stopping all three and
restarting them in dependency order.

None of those shared resources are visible to the OS. There is no clock,
reset or interconnect provider for HPASS_CRM_COMMON or the AG_NOC bridge,
and the AP has no register access to either; TZ programs them on the
owning DSP's behalf while authenticating and booting its PAS image. So
there is nothing for the three instances to reference in common, and
nothing for the clk/reset/ICC frameworks to refcount. What is left is a
firmware sequencing contract, and both cluster membership and which
instance owns the shared resources are inherent to each DSP instance
rather than to the board. They are therefore expressed by the compatible
alone: the qcom_pas_data of every member references a static per-cluster
descriptor, and ADSP0's marks it as the root. Instances whose descriptor
names no cluster -- which is every PAS instance on every other SoC --
keep qcom_pas.cluster NULL and are completely unaffected.

Two invariants fall out of the hardware, and are implemented
independently of each other:

 - Root-first bring-up. A dependent member's start blocks until the root
   has booted.

 - Coupled, two-phase teardown. Stopping or crashing any member takes
   the whole cluster down. Hardware testing showed that whichever
   member's PAS/TZ power-off happens chronologically last always fails
   its own graceful shutdown ack -- both the sysmon SSCTL QMI ack and
   the SMEM-bit/IRQ ack -- regardless of whether that member is the
   root. So phase 1 fans the stop out to every participant concurrently
   and waits at a barrier for all of them to finish requesting and
   awaiting their own ack while the cluster is still fully powered; only
   past the barrier does phase 2 let each member actually power its
   hardware off. That way no member is ever asking firmware to ack a
   shutdown after a sibling's hardware is already gone. On a crash the
   cluster is then auto-restarted root-first; an explicit stop leaves
   the ordered restart to higher-level policy.

The remaining wrinkle is that a cluster member must not send SSR notify
to its siblings, whose firmware cannot handle it, while still notifying
non-cluster peers such as mpss and cdsp. Both notify paths therefore
suppress receiver-side on a cluster id: sysmon (in remoteproc) and
glink_ssr (in rpmsg). Since RPMSG_QCOM_GLINK does not and should not
depend on REMOTEPROC, the id is a plain opaque "void *" cookie on struct
rproc, plumbed down into the glink edge rather than looked up through
struct rproc from the rpmsg side. Note for rpmsg: this adds a cluster
argument to the exported qcom_glink_smem_register(), whose only caller
is qcom_common.c, updated in the same patch.

Changes in v2:
- Rebase onto next-20261127.
- Drop the qcom,cluster-root DT property (Krzysztof); cluster membership
  and root now come from match data.
- Use guard()/scoped_guard() for locking (Konrad).
- Drop the of_device_is_available() check with the property; an unbound
  root yields -ENODEV from qcom_pas_cluster_wait_for_root().
- sysmon: also skip siblings in the sysmon_start() catch-up loop.
- glink: return NULL from qcom_glink_ept_cluster() for non-GLINK
  endpoints.
- pas: signal root_booted only from the root's own start/attach, fail on
  a crashed root, and raise the root wait from 1 s to 10 s.
- pas: enroll a concurrently crashed sibling in the coordinated stop,
  and leave its stop and restart to its own recovery.
- pas: pick cascade members under the cluster lock.
- pas: withdraw a participant that rproc_shutdown() doesn't stop, and
  leave the cluster before cancelling stop work on remove.
- Link to v1: https://lore.kernel.org/r/20260815132541.1575121-1-shengchao.guo@oss.qualcomm.com

Shawn Guo (8):
  dt-bindings: remoteproc: qcom,nord-pas: Add ADSP1/2 compatibles
  remoteproc: Add cluster field to struct rproc
  remoteproc: qcom: sysmon: Suppress notify between cluster siblings
  rpmsg: qcom_glink_ssr: Suppress cleanup notify between cluster
    siblings
  remoteproc: qcom: pas: Track HPASS ADSP cluster membership
  remoteproc: qcom: pas: Sequence HPASS ADSP cluster boot root-first
  remoteproc: qcom: pas: Enforce coupled stop/crash for HPASS ADSP
    clusters
  remoteproc: qcom: pas: Add Nord ADSP1/2 support

 .../bindings/remoteproc/qcom,nord-pas.yaml    |   4 +
 drivers/remoteproc/qcom_common.c              |   7 +-
 drivers/remoteproc/qcom_common.h              |   2 +-
 drivers/remoteproc/qcom_q6v5_pas.c            | 648 ++++++++++++++++++
 drivers/remoteproc/qcom_sysmon.c              |  23 +-
 drivers/rpmsg/qcom_glink_native.c             |  26 +-
 drivers/rpmsg/qcom_glink_native.h             |   5 +-
 drivers/rpmsg/qcom_glink_rpm.c                |   2 +-
 drivers/rpmsg/qcom_glink_smem.c               |   5 +-
 drivers/rpmsg/qcom_glink_ssr.c                |  36 +-
 include/linux/remoteproc.h                    |   3 +
 include/linux/rpmsg/qcom_glink.h              |  10 +-
 12 files changed, 749 insertions(+), 22 deletions(-)

-- 
2.43.0

