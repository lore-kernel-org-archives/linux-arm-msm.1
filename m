Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428332;
	b=SmFJtW6xbnfGYHtC4n+Hd6yzCkF3W4tfveDTK35h2Pgj56lAbAccroEnTZE1D/xrNpSO
	 044JtYxSWUniKuPFgUX371nioFF4xszqQyTqACRG6AzTebObydwiBZPE0AtVhvOpjnVqO
	 SxBCyg8GNKKu9GmdbvHUWE9k7Gkkoh60QYKtS68vf+1xLgtIO5rrBUaECbZY9FcbeILPQ
	 UOhbBpQFUbuKxfk23cDfcdUzbTpGaRRNqZCeHCw37qbwC0VSXuyhi0zP4nVkSpyTPR04k
	 +o7vV+93ZEUK9YAaSqtL8j/Bf/slltaX7QKDgOK6GDdwbMI0rUrzAPaZHXGA9Vz98Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJkI0y0Gy0=;
	b=4928ponEZ09z8ZaAv1gDoAqMtYbdcZTilbzkIdfrLGkIR9I/yg+QYlQmSsTbnShDs8XJ
	 mB2D4JtFDrAjlTyGu2igcRR/YkEIX3sINddDJ9dHgPCkGutBCf28Kx9kgzUiarW9Jn+iG
	 9xYGS8iZ4vH/ruzvW11f1iy3fNpCNRdhZGOKZ9dL0FfvzYRI/t+dTcTdZraYt/F/NwkL3
	 OIUcv8QrBD1ToIPzxeu3UIlWKoM+8nFq4kEGx9BWtzdzjdLWL4xNpGloeYP+SpUv4DSh+
	 4Lfd3CvFi2jGVwu4GQGMyhDmKPr9uPmpHXdmooIgWV7Y7nJi1AQL1SyZLNhhl6aXAcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVEMFeur;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kWXMqjZd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E01606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E01606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVEMFeur;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kWXMqjZd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGWw3909926
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:38:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJ
	kI0y0Gy0=; b=UVEMFeuryPYoKDDln5oTOwdOMFYq1NbsLcIVeQ6PB3AWjYdvCCz
	UJpXOcMeprhPDeqF/dBkbtVseUEXvvaUdhjwCauVco1NjbRuW/Hrxjn/cxDv4L8s
	f2b0boI1n0nKVXOTjAK77S3wXQtWhHWr4CfPt9At70ZM9QzUFnwW2vXzG56GOJwE
	VB5bIKebbNdhHrLqHGdvBSmZWDE9rVkGcMVUdN24IZGNn3wklwEREebc2IKQsi0b
	dxJJdc+S13cvMfaD9OGxoURMPk3HEuiYbULr3X6+GSCQFTfWLtBOwx3vN8jPeGvT
	cZXfXZlJ6rMbpbXfJXmbPwWoLVSgOQH5HMQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2xye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:38:44 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso5679255eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428324; x=1798033124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJkI0y0Gy0=;
        b=kWXMqjZdbdlJITS83RKOVw1IaHsj/JUTzBS0DgaXt7YFxRjfyYNwZtzOt4B1UfWY3V
         IDkwrw9+AGHBwh4cmRd6B4fii4p/F0+ZIvEpvElEGqBbkIem/6Xo0yn5hKd6B9UAXSFg
         Eq6NrDHF56/M+fKV7Vj95QOMmRDeJECV489espzYNolrXLo6DqFwx7+ZDSgtcDmBHi/6
         pXukRg6Io23fFQN/JsJ/BTImmzR0eawullzStNvGgLHu7Zh50FE2hwDPqKy/EoE70Du8
         sWKcreZet6VwlAdmYOXAU9FlfbPsnty73mZzC4WhVjQ6kr9FkolPDSUWRPhtNebUmpj3
         HpUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428324; x=1798033124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJkI0y0Gy0=;
        b=URr+AXF9JEP+hWGkOzillrUfL+LAFZaoypAHKPLUJk8+two8cZlUxDrl8hFE4ui3m1
         bxQIVSVe2hmFg3Cp/w0aaEtgLOVtRsgC7lw67yDOG/cBCj0BfcrbO+ox+7cMCEvE34Yo
         6TPwmcL5kTtdw2ScRosBO1swDn3k146sJHZdFriLBZvqnP5vHyo26ICsAJSw38BC4eU1
         AoQCvkg+HZjz7QT7bp+Qtpd2b+96bpM4yxyQhLtESL4pPWlRBx5up5vr2pzIvc71SviT
         B4769dgtDgrAdouTgcpahSTy9vqLOuq838Q36fOeFEnYNYD0WsNNMu+OHddbrzY2ZmMi
         AmTg==
X-Forwarded-Encrypted: i=1; AL+hErFJtxVyXDRKKCCFnZgwE/7NnvlLE/2GVrZ07dvB82R8qTgz06eTgs4x2x1dOr0iWr7omX5TKsTKD/pIiEkF@vger.kernel.org
X-Gm-Message-State: AB4q+uFOh6EpriZe/SXkk2Svgl+ysTa233K2suJRjLvtBTEhyGF46BqB
	HyHeuO1LTXzp1IKAe85ipWbN0W5OcjRkD0cY4gbZabkiT/P6zEWHXJSpz+1S4mb7zCKn1I9zfV9
	oOAQygUCBZeZhLrNNQ0KLAogZin3iZN8GQxeeLrn+q/SMOCF8H7SIautG+hWl65iKOxEb
X-Gm-Gg: AZFdTZe6/OZklXdnUmQoWxqhnjrQ+m+ygFiPPWsPtP20XoesgLg3sHQQJdPJjDMCuCG
	zZTm6mNTBj7yAJcnm5Kn1S/I5+1qVW2ZiV7CqVCVx2Y22PeAaUBAB0gx2+wjYvKNm6Kj3qj/EJj
	b7AdzmP5PHagPR/lwcCpfYkUZW78RhVsPbtU51jeSa40PH+pR4UFMXZowLWXxqv3laJtdm4G4gZ
	9656Ij/mFXGVhen1q3teM+kv50B65RuS60UV+i9aXf4aEBX55DA8PGFH7RUJ6Z2Lp/f9JhWA0Uf
	vfmJ9ioXGf8AbQQ2Xf1XqT/MyVnGqQSJPAPAC0pt38qOeNg+XlAfUP9V1XBNjTkZM7legSpqT4v
	fir2ZlCg6Z4bYrbVZuQ7wUH4tHJwhzmhZ6R0eTQJr6/0L1K5lZfN9w767S7mQ2w0aCwMAeXUgOu
	WsxrvYuSs1WFflUp/aMLQZMiSU0KkMg+SFWvo2RwhN0y4=
X-Received: by 2002:a05:7300:238e:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-38a578056f1mr2956959eec.32.1797428323995;
        Wed, 16 Dec 2026 05:38:43 -0800 (PST)
X-Received: by 2002:a05:7300:238e:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-38a578056f1mr2956923eec.32.1797428323304;
        Wed, 16 Dec 2026 05:38:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm13262749eec.27.2026.12.16.05.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:43 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] soundwire: qcom: Don't program port parameters that were never set
Date: Wed, 16 Dec 2026 21:38:36 +0800
Message-ID: <20261216133836.242910-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: Nlix-9nsPEyAUN-TDecdhLD2OnsR1czz
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229464 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=07tP5E-SCWN8ltQCHi0A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: Nlix-9nsPEyAUN-TDecdhLD2OnsR1czz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXzdTRXs9Y08/i
 j9i/w4LOjZw+nt1B1h5zqJZbHaFobB3MgxMFxk5YbEAOr0KpzzwcLpxHYMzvdLiOa7iO6jUt6h9
 nEe9zNt4XAeSJTbMAqSvxmwvfInSVmE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX7avmzY+JRCRI
 X9bZw5+PBwcAJojAHR/vAWGIYt23YdA+ag7eq9QWFDGe68BIBQrElJqeCTzeofFWaxnqaZncsAn
 fQUiL6O/BxPG5TJoS9bOdTaC/O0FpDg919xRGW6DSzROaau886g3gqrpcTp0T5i+rLSYd0dzx4U
 wpLSMIYWDQn6K9POKV3n61+tJzj77fQHRH4A5A48EjkYta1ynrFDA32Rdm5EnaEy496/AyF5oKm
 47S6XSQUlA0uhB427eybTkrgphpH5OmpSTRHs7ll0xxyw8eN0F11ekbXBIKfNH/7riAO9w7A8GH
 FOo8YyHFUlVSYtu64qvaNQCCnzDDk/DkweHVh23ZPbmNj/DDlIsmLuCS543/yNAf+cnEg1kAxK4
 UTfENCqOr5m3Kek0B0sujYkHZ96MgOJTy1I6Okaujr36D9N0TgHWiwj1EeNcw0xifEmljR1cVZc
 j+b30QaiXxNzoSD+64g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054

qcom_swrm_compute_params() only fills the port parameters of a master
port whose word length is set in the device tree, but
qcom_swrm_port_params() programs them for every port. For the other
ports, it writes bps - 1, i.e. 0xffffffff, to SWRM_DPn_BLOCK_CTRL_1() of
port 0, which is the register 0x100 below the block of port 1: 0x102c on
v2.0 controllers.

On X1E80100, only 2 of the 13 ports of each WSA controller have a word
length, so this write happens on every speaker stream. Since commit
55207a5b6959 ("soundwire: qcom: add multi-master support"), it also
triggers:

  WARNING: qcom.c:1234 at qcom_swrm_port_target+0x70/0x88 [soundwire_qcom]

No other effect has been observed.

Skip the ports whose parameters were never filled, which have port
number 0.

Fixes: 128eaf937adb ("soundwire: qcom: add support to missing transport params")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..8346d0aac86b 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1209,6 +1209,14 @@ static int qcom_swrm_port_params(struct sdw_bus *bus,
 	struct qcom_swrm_ctrl *ctrl = to_qcom_sdw(bus);
 	u32 offset = ctrl->reg_layout[SWRM_OFFSET_DP_BLOCK_CTRL_1];
 
+	/*
+	 * qcom_swrm_compute_params() only fills the port parameters of ports
+	 * with a word length. Don't write bps - 1 for the others, which would
+	 * put 0xffffffff in the register before the port 1 block.
+	 */
+	if (!p_params->num)
+		return 0;
+
 	return qcom_swrm_port_reg_write(ctrl, p_params->num,
 					SWRM_DPn_BLOCK_CTRL_1(offset, p_params->num),
 					p_params->bps - 1);
-- 
2.47.3

