Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646622;
	b=OloGfrpZEo2lCSvIUUxxgYVpnP0jhFV/pEaozkk6zYmPrbhaI8VglBPNg6/FF3hn/6VN
	 0UX86XsdOxJKC3E0rfPyq5yyvbeP6qBEu9d8vLWPiQeQB9e3UkHtO0NFi782g8fRrpB64
	 9m4DvzLpIWi/Jyb5uPQOAZpZV+hKNn/CNOOOKBdnBoEm4wFfGJDipK4PNclU2amQSdB0A
	 4YOqn0viafYotVPW0BOHflSYb9sCoLck83b9zz+KiN+idgRk8rtXBIAVt9fVH0n9Ng5hV
	 /iKNO3uteILCLJ0MYgrU/seJ8fV2j3xEHpJLE5FD/A5fPjrKm704v9L155ffaEFmxMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
	b=Ea/CwPjhm6N8I6aF28jcOO0KBUAmS/BHGaTFDbGwiwd9kTdFRUmXMFMIQfAtStJBY9Sa
	 7QpVWqA/dTRhW/YnMtYqD1asDnqcaLSaJUvfYsnaVyTPmwvZTfpnQOT3G/wEgP01fHrDE
	 heekQtdW+X5o2V56X/9j3mT0sT5XodnQgUn0yJR2uvmd0mfRW5qfvFFeSNX45he+E55n+
	 LPSnP4b6x+/8yZW2ZR19dNtDl9ro1XhiKFA2DVufAQswrSNOGOtqRvXEDzQ9Gj2E/mzHU
	 NrBDcyD/uenZRlKK81R0sOkC/foiSIQhIY6kGFBVvYp9UOOAtX/oiiquFfncdPAiJmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anRF+0rU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A9ls8OiM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6B0606A32D
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC6B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anRF+0rU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A9ls8OiM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ28bQ14025346
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:17:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=; b=anRF+0rUKGRzlUge
	gtKGoGecJe6CY7b5uN4OTiZ2NNVcvL5MB3/4evmh9nWtnG87F+9Iw/l97AtYekcs
	vJaZIFSBbRTsOJHEM/yJ+xR9hkbD1P7ZGYYlMFESxU0cLGBAyX5bLWjTjlkQm8xn
	JComuEXxriDsd57/HAY1lwWppylqc3k9mcO0eIbaLQaPPrDo19r6qfQ1Xigg54ls
	Bn3pSSvkE9hYe5+LBN+xMLYBk0ryCJU3c6Yl4cYUnER96gKQnfSFO3RVwPR9BaRo
	fcE0SL6HWEqgCluXisk4r/wZtAdfHMfAU6XO49/iU8HMq0GCe6Mv70EzmJetdayD
	IGMdTw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrr0rt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:17:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1768595b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 18:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646620; x=1798251420; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
        b=A9ls8OiMzL+65nDj7nNqJgoPkPzEEyVwI/2oHr3x3+q/eZwBJWpU+trlR/KFvHMbgZ
         cIKpBDD4k03S8eKRebhuEKVbZHimbPPWeun6m0mip3SWsscc0Bnp0CiE4jNIN/tZuzab
         GKdPg/A3psiY0DdKw3nxLY1VF7Ji+00Khw3gqUBnX9ZQ+OVPA27tia+hhtl8IyYyrz7z
         ZlHsf2Ra7e0frsnruBTCasrQQW5/1VqhN8DYpfRHN2srRPyJdpffOP14Z6PBlKQ7YEgT
         AahQEPjMBo5yhwf+Equ8vIaUwOpK4NgKeB9EEjeaNqbp7by7y0ClQOb88MB8Lh7KR8V7
         AR9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646620; x=1798251420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
        b=NAjSkYJ14Q5xt3FhrbNZFxhoEzAkE4xYg8uoKUxJDgG+y8s+cryWgocLmNPHkjgT2+
         rq2z5w2CrvWdwMcuPiW/TbwGaHelrn7yNS/d3ueh/cFlBNSAUBJxd3P8+n0XJWF17ojH
         87aotf3adIMN7Yr5yl8T1ZMD1udoWQr9DP7yk5fkK7hoLCZDAcP+FdxUXVJfg+485Jbq
         i/MP9wJ4uPYw/Fq0B8AC+evZNTxN4gAEi1QtcolzfVQ4WkE578oeXSZULhLz1R+Ki0wo
         BbgWN2HkB/AcgZX484q6T6Bk+FxpEBhADy6BoAYcLbQ6HaXoWZWDC18KLgVy/rh9Hmkp
         SRbQ==
X-Forwarded-Encrypted: i=1; AL+hErERyN+tuWdith4TtPQg1Q+J4GXFVjg/pALd3rmbQEFr4Fy50iP561HjbL9XvQXE/Y9okZn2BSWHotmBReSR@vger.kernel.org
X-Gm-Message-State: AB4q+uGdiHUNuNnhdICQXkzKmaekbM6w1g6ynoyxZVq095IkxjpelBS7
	39hPKIs/bYfZniWQDRA4GAwrPFWenejXSjYeRoekZZ7Um34zO1GHSc1zkr/dHW/Ot2RHc0PtFem
	T9G1uM+56K6QDOwAK/JHnCkV+6KRFhhPW3HSyxUT1WX7bDBUeZozkTq9tIMb4nDkL6GVt
X-Gm-Gg: AZFdTZcoiWwHWR3kSw6EJHvIFLNc+7BW9dBK2EEWdcC2eFjPRds3AtpL0uZYY7VF//9
	n8L7L0HVQkt5/feSrVMHRz8Ulsm7la8ZA235rscijVsWcVFJQg2CSAqvPRGKbkFwI+nBRFXnTkP
	VlQE7wBRH2n6icketYqEMh4Yk611xwjnI2SsBWRq4rnNQZWawlpQDe+r9p/c+uOA7+6Z3lm0X5x
	0zPWeLG8+FYOkGEulDgONmPF5U/eObphiadUDll0xg42p4ZHrF1W1RNFztwxaY8sSwPcHxWK4iF
	hY94pNRJkfOkWeA4jZOfKMjT6+RkZ5+9zM83ti1B8GrZ98bfSpHJk49MNswcKwwt4pfJuWhX6+H
	Ar9fgLkcTwljrbWisUvhSiPyHldrNxi+jXaCiBDuL7yAoTn4Ou/AMnTU49ob+sqcCJ0Hmc6HCag
	s0M9imd/1Epehi6J6TKDw=
X-Received: by 2002:a17:903:1a6f:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f590d90ea2mr2063565ad.11.1797646620319;
        Fri, 18 Dec 2026 18:17:00 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f590d90ea2mr2063245ad.11.1797646619836;
        Fri, 18 Dec 2026 18:16:59 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:59 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:02 +0530
Subject: [PATCH v7 6/8] wifi: ath11k: Add support for MHI bandwidth scaling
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
Message-Id: <20261219-bwscale-v7-6-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=2825;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=00qFRlBmsgrZNkzmQzVjR73weDySzBF2Lznxsr3nfCw=;
 b=ajqTQWzDpvodKTdfXqy/ahgNbhYLVOjw4K5VNnflf+rbxD0bZZT+LeWvnwcGKdpzVB59HblNG
 SU6HJ5BK1RiCgHxScZx38hgmCYjDDxRHfu3eoLqHx/0UKvK5cP2n6RV
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXz3MMOXVbwnqF
 B+JixU6jzwVintT4z0oXCGXvidlpxgji+N8/IVoxisG0qd+MLfuR0nv80T30Ugm37ZSug+5zABy
 nay+Ec5882pCbtJQjLMy8kA2PK1qSOFX7CkPKiad/Qho6TaZ0oEPHkl17Y8fYiO9Z2KX9syiK/p
 wMMSMfNPfWrYc4ZuYIylzeJk8iN7pbhuQJmk5VzGsEcvOKQHafy5e7SPsYgQxyWWcH5wv24yVfK
 FZfkwyMbnIZpHlqJOTLcyitWYPAHl82iiLCY/7ouW5gqqmC/cvbD5pY5JqnN4+bv8Yo8rdL64gO
 2tpFlVb0OHb36kc5nxEEP30qizMLR835qSXSyJtLpWB2V5iqpzRPrCDHWbtHYvk9Xw2HwqgDJ/0
 gAhJ7YXsbxalu751hNbFBxe7zz6RF5xJO9ti5EJyMwB3mD5hx65VqzpbX5zl1b5iU65+deogmop
 0A4X1nS/ARZR1hMTZ3Q==
X-Proofpoint-GUID: xsmWmMSBqTavpJybur88YW8nhjcyI_vg
X-Proofpoint-ORIG-GUID: xsmWmMSBqTavpJybur88YW8nhjcyI_vg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXzx5M20822oA6
 LwfOdwrnw6VJ9d8I+0uestBWslqGMvc2q7SQSZjPzfqAv2WjJyTcVaQDVUwG0GkDvkkOgai+1Fk
 zBYy9CMCD5cT3xgu9cg6uxRxe1DJMnk=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b25e91c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=7uZxxMFRC7_hs3sx8zEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

From: Miaoqing Pan <quic_miaoqing@quicinc.com>

Add support for MHI bandwidth scaling, which will reduce power consumption
if WLAN operates with lower bandwidth. This feature is only enabled for
QCA6390.

Bandwidth scaling is initiated by the endpoint firmware based upon the
bandwidth requirements, if there is high bandwidth data endpoint requests
for higher data rates or if there is less bandwidth they request for lower
data rates to reduce power. Endpoint initiates this through MHI protocol.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04546-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Miaoqing Pan <quic_miaoqing@quicinc.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mhi.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68..65637fba92d1 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -20,6 +20,7 @@
 #define MHI_TIMEOUT_DEFAULT_MS	20000
 #define RDDM_DUMP_SIZE	0x420000
 #define MHI_CB_INVALID	0xff
+#define MHI_BW_SCALE_CHAN_DB 126
 
 static const struct mhi_channel_config ath11k_mhi_channels_qca6390[] = {
 	{
@@ -71,6 +72,18 @@ static struct mhi_event_config ath11k_mhi_events_qca6390[] = {
 		.client_managed = false,
 		.offload_channel = false,
 	},
+	{
+		.num_elements = 8,
+		.irq_moderation_ms = 0,
+		.irq = 1,
+		.mode = MHI_DB_BRST_DISABLE,
+		.data_type = MHI_ER_BW_SCALE,
+		.doorbell = MHI_BW_SCALE_CHAN_DB,
+		.priority = 2,
+		.hardware_event = false,
+		.client_managed = false,
+		.offload_channel = false,
+	},
 };
 
 static const struct mhi_controller_config ath11k_mhi_config_qca6390 = {
@@ -311,6 +324,21 @@ static void ath11k_mhi_op_write_reg(struct mhi_controller *mhi_cntrl,
 	writel(val, addr);
 }
 
+static int ath11k_mhi_op_bw_scale(struct mhi_controller *mhi_cntrl,
+				  struct mhi_link_info *link_info)
+{
+	enum pci_bus_speed speed = pci_lnkctl2_bus_speed(link_info->target_link_speed);
+	struct ath11k_base *ab = dev_get_drvdata(mhi_cntrl->cntrl_dev);
+	struct pci_dev *pci_dev = to_pci_dev(ab->dev);
+	struct pci_dev *pdev;
+
+	pdev = pci_upstream_bridge(pci_dev);
+	if (!pdev)
+		return -ENODEV;
+
+	return pcie_set_target_speed(pdev, speed, true);
+}
+
 static int ath11k_mhi_read_addr_from_dt(struct mhi_controller *mhi_ctrl)
 {
 	struct device_node *np;
@@ -387,6 +415,7 @@ int ath11k_mhi_register(struct ath11k_pci *ab_pci)
 	mhi_ctrl->status_cb = ath11k_mhi_op_status_cb;
 	mhi_ctrl->read_reg = ath11k_mhi_op_read_reg;
 	mhi_ctrl->write_reg = ath11k_mhi_op_write_reg;
+	mhi_ctrl->bw_scale = ath11k_mhi_op_bw_scale;
 
 	switch (ab->hw_rev) {
 	case ATH11K_HW_QCN9074_HW10:

-- 
2.34.1

