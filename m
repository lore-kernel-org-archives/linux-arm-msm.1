Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283758;
	b=p7j7Z/ibZcyjj7gawGG9n4qmd5dc1XYKrcqBp6FXw6dv2xrxcqxo4siojZzi8gM8mIDb
	 eC4maJxihleVxciYzFwoFppxKwlwDJYH8pMJqz0mt0vIhpGrAnaYE8EJJt6rtA8R4vFII
	 NtBOEGn0fbCoYaCg8GlKLO+jyK8xZc1EejgT0ElZc6Dxp5Y9ugSvBPVb+H9GtlfYim4ow
	 ntrqtPVaHREmZhZcNmyyJLwUoEMr8FLoiBXxJaiBK/LOd7fqkdf8zvJxhCHtCumVWdUjg
	 qvq1qQ9OwUwHIz0hIt8CdFd59lOnsevDJb9PgPByWpP4CKn1ES7SBn24ZikxqLf7kkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E0+6JlbQOS+MDZQ83+lFNUuGiRWLS661A6nmCkuXl/E=;
	b=rG8rq9qlTMLfrzdsKQTikn4O8PRWI5WY4D0TbIKiCi80oUN66G/Fj5u5z+89YULwvUM2
	 d8KbH68/bqGXsAZMUtoJZU2/amyCYKxvDKh3xoCOcifT0xZFVwNfIYS0C1gEAYcRTi55c
	 oLObmr7JnBxYJRfekmQ4JWUrdbujKU7VUElqUW2J1IEoAMKWKyIQd3YYxyPdH5hJ7YO1z
	 U6/sN+MvhgWpQtz7r1p8UJlKdVljtZqgKOpQTd8M+7hQk2AMCHNHOa66awtwCUAq1tUm6
	 pqY2ZPmPDxCaKEJO6N+6cuMGCh75GDbbJmWEe30nkXNEqtMt6DSsmmr/ue3xqAk7ohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PZVp576q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ani9YhkG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3786D606A333
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 07:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3786D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PZVp576q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ani9YhkG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kAvW2838492
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 07:42:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E0+6JlbQOS+MDZQ83+lFNUuGiRWLS661A6nmCkuXl/E=; b=PZVp576q5y4tRxni
	jTAfmQSXnv7/jr53/8yjaXkmpytubK9Vv8o4rlG6YQVBQ4ge9qJTFzxl9fjAkBQc
	rZaVkkRdPrHU4CaPxrf2csSOpGOJRqWoyZgncg2NdQdmMQyZsjELFb1Uttb1eWBZ
	JGNF5Sl62WjGhvZXSl9PNttX3revxxupA88oN0y1t7d74w7fNE7oKMXv41ZwYC9p
	Q0z6wa7+guo6MNC11kiNuii+hjYIgm756KCH72IVlknWe0d0FYXe+yY4PvLSEmK8
	qMUl4k78ZFELVIpmYmIi5PU5INE0dRIP27PS5MNk8YvDiJGhLGeMzP6yQvKMon3E
	y3CaFg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78m4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:42:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-89f84753b43so11213877b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 23:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283756; x=1796888556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E0+6JlbQOS+MDZQ83+lFNUuGiRWLS661A6nmCkuXl/E=;
        b=Ani9YhkGdHoEGsQRzNc3Am2PFvDOymhaufR9oXz4cU/7CoqmkXNucmx5dRIFrDFa83
         EJU3ekahCCpUj4pg6Fz5EWx4XZKHM/PfJ6c6YekFWwgbK9LXyoEo7uqqiJn7fDS0OJPh
         Kg8RnKm/p9GO8hBFKgSUh8T9ujAVFXQc/+T7z9a8Apr0hIRk83fxFpLpySQnmHIZz+1r
         bKsFfyTxQEZO2L6cYNqgwms9wTdTw6hnJsd+MLwJ9AV5fPNSTz1Ilf4DAtew3tWcgT6R
         n2lCdDDUx/dKs5tSGGzWK3xreIcK4dAno3H+Nzr6wNmV4oNkQEA9e1i2k1611ry5MtlC
         5u/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283756; x=1796888556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E0+6JlbQOS+MDZQ83+lFNUuGiRWLS661A6nmCkuXl/E=;
        b=Gesqz4P9558A/0wPChYOZy9J0E0u8Cm+KzN/gRB1iF7gEUKE9R0jyEXv1A7gD6VilP
         7Xno+rtosXFkDGmAcrS0NhMzowMUfe6rlKRaZyJ/ceZytvsuujXL08KaiTCKdfkxwoQp
         TR0Dgc/8FACg+V7etQpL3/+QhAx0cJOqE7PFGz2QPU/0WKm6uiJkVG86JGIaa1SQfPnO
         eoh+BgWXusEU/5UIK3dyZEHWK8WUPeCic+dw/p9K/b2zrqWYMHKs38nQRWyH43Itm4O6
         pPEqE15CNOLK5WiJIHsGltwCljfzPnT8vwqp68A0Ja34byHz/Qu2cCbXAVVo7Ep9rphW
         SALg==
X-Gm-Message-State: APuU4Z9aHBLaAR5h6uc8Faq62oMTndOj/DP/fB8+XxwBxF5RPyqvlI8T
	YV2KsIkmH16rcx85KCbtTmrUpUgEH+5ugMo2/d9H6Rj2O2ZA2EDkR7dMwiVrGImd4NwUO7qOphR
	eQEapqNxAwYHtUEBF5Zb48dDySlvA6oc+VDHeQ40A6lif7QE3n6JuHkITdgcJITS6TCSt
X-Gm-Gg: AZFdTZcYyzCS9gSHri3wYw9h+xB9cyvMH0rh1GQSKu4+CJL7M4xOepSU/Rs8T1tmuY2
	o6EIMTab1oeRHFSHjbLHPmglWjhlmtaaDVvHY4KyLx70+Mwya+TNJ05ETv++8HZASifUHqF0WKh
	iqPt1/QlU5224YIqQfCG/x1aR/9STCyx0pqG1ztpTDj56tRFa0n2JgATmaXn7N7XO37LU/CtAht
	lOCIhUxCM1yRkFz+6ArIgzeMAvkiKd/yruruS5lqqaIdnmb5FnJ0t9Co+TL8SdjXUgLBSNgArVJ
	9+G2inAWly4K4FNpdS3QVIzVs1nEC8Sgqn+ToMq30d7okyyS3mg/mPluBhCfdyoRlXeUcmkfTsC
	zxGail3Xbvu1a2B03jFgyLqHLmMd5yMsevfMIMiCrbRb9rCp2XsUGsbZizVObBGFM9hJQ4Yebkt
	CJ
X-Received: by 2002:a05:6a00:4109:b0:8b6:54c2:a760 with SMTP id d2e1a72fcca58-8c87bcbdd7amr42736543b3a.13.1796283755873;
        Wed, 02 Dec 2026 23:42:35 -0800 (PST)
X-Received: by 2002:a05:6a00:4109:b0:8b6:54c2:a760 with SMTP id d2e1a72fcca58-8c87bcbdd7amr42736529b3a.13.1796283755395;
        Wed, 02 Dec 2026 23:42:35 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:35 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:11:06 +0530
Subject: [PATCH 4/4] soundwire: qcom: reconcile a retained peripheral after
 controller re-probe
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
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-4-046ce68c8b0e@oss.qualcomm.com>
References: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
In-Reply-To: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX2JUA2DdYeiyz
 sfIoZETCPJ4OXj2UBPHEoqS0VyzROmmsYdZ1ysgDtB34vkDBXf9zIa69srW2waU5jSyDMLmnjB0
 5GIrkC1T865VNrt+wcHat0+b8idX4bu6xk8hjYOPvhTvyhU0WjrEW/rsYbIPfIauuGkGHBnSXgM
 +IUewhHKBg2d93CbT81oqPX0IeIaJ4KSIYMl7Um6WX2Vcr0VelvYGh8OBQyZmcX5iIfM9gs5btl
 5eFHnvEvtM1VbbDENyeucfeR6PCJG0fE41sarPRMSsdukoZDkkqSszsGnDsw/QvdrsM1qBC0B/n
 JFFm6CZ4sCgZuUT+z87CbTbljentz8DJobX0MCT2UW62+p5lJSI12o9pDZy7dEtndNNbheAtbwY
 yrh4onWV+fGi84zTzU947556+ibTOo+gKcAVYTrZLy1Fs3uWUOftgdqqABHvBc8UzOUW1nt5F2I
 UkNl4grC6sY37Zn+lmA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX/DJjXESGIeJH
 OwUr6teYoJ8zR0ICmSSFWvNkxOXU2X1vl/1FmL/x6itTkXLKeth0OQgyZrYtvcUBICUm1WjZyRQ
 +2tWiT/l6xPS9S5hsYo3SS60TWDBJ8Y=
X-Proofpoint-ORIG-GUID: BzTw12Yn1wLKp79ROtPyAacv6DAa09Jx
X-Proofpoint-GUID: BzTw12Yn1wLKp79ROtPyAacv6DAa09Jx
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b111d6c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Cij_wgMHZUE48VMmQUcA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030030

Normal SoundWire enumeration binds a peripheral through an attach
transition: the peripheral asserts an attach interrupt, and the
controller assigns it a device number and binds it. A peripheral
that keeps its previously assigned device number across a
controller unbind/rebind, because it stayed attached throughout,
never generates that transition, so it is left unbound even though
it is physically present.

During an ADSP restart, the controller can reprobe while the
peripheral remains attached with its previous device number.
Because there is no new attach transition, normal enumeration
leaves it unbound.

After the bounded enumeration wait in probe(), check each attached
device-number slot's SCP DevID for a uniquely matching unbound
slave, and bind it through the same device-number/status path the
attach interrupt uses. An already-bound peripheral is left
unchanged.

Disable the status interrupt while reconciling the slot state,
since this reads and can update the same slot-status state the
threaded status interrupt handler writes.

This applies to the default and primary roles, the only roles that
register a bus and reach this point in probe(); the dependent role
returns earlier and never reaches it.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 71 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index b1656412ffab..95d3e4ecd2a9 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -772,6 +772,73 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 	return 0;
 }
 
+/* Caller must disable the status IRQ while updating slot state. */
+static void swrm_reconcile_slaves(struct qcom_swrm_ctrl *ctrl)
+{
+	struct sdw_bus *bus = &ctrl->bus;
+	u32 slv_status_raw = 0;
+	int i;
+
+	ctrl->reg_read(ctrl, SWRM_MCP_SLV_STATUS, &slv_status_raw);
+
+	for (i = 1; i <= SDW_MAX_DEVICES; i++) {
+		u32 slot_status = (slv_status_raw >> (i * SWRM_MCP_SLV_STATUS_SZ)) &
+				  SWRM_MCP_SLV_STATUS_MASK;
+		u8 buf[SDW_NUM_DEV_ID_REGISTERS] = {0};
+		struct sdw_slave *slave, *match = NULL;
+		struct sdw_slave_id id;
+		int nmatch = 0, n, all_ok = 1;
+		u32 recheck_raw = 0, recheck_slot;
+		u64 addr;
+
+		if (slot_status != SDW_SLAVE_ATTACHED)
+			continue;
+
+		mutex_lock(&bus->msg_lock);
+		for (n = 0; n < SDW_NUM_DEV_ID_REGISTERS; n++) {
+			if (qcom_swrm_cmd_fifo_rd_cmd(ctrl, i, SDW_SCP_DEVID_0 + n,
+						      1, &buf[n]) != SDW_CMD_OK)
+				all_ok = 0;
+		}
+		mutex_unlock(&bus->msg_lock);
+		if (!all_ok)
+			continue;
+
+		/* Match the DevID byte order used by the generic enumerator. */
+		addr = buf[5] | (buf[4] << 8) | (buf[3] << 16) |
+		       ((u64)buf[2] << 24) | ((u64)buf[1] << 32) |
+		       ((u64)buf[0] << 40);
+		sdw_extract_slave_id(bus, addr, &id);
+
+		/* Reconcile only a unique DevID match. */
+		list_for_each_entry(slave, &bus->slaves, node) {
+			if (sdw_compare_devid(slave, id) != 0)
+				continue;
+			nmatch++;
+			if (!match)
+				match = slave;
+		}
+		if (nmatch != 1)
+			continue;
+
+		if (!(match->dev_num == 0 && match->status == SDW_SLAVE_UNATTACHED))
+			continue;
+
+		/* Re-check the slot after the SCP reads. */
+		ctrl->reg_read(ctrl, SWRM_MCP_SLV_STATUS, &recheck_raw);
+		recheck_slot = (recheck_raw >> (i * SWRM_MCP_SLV_STATUS_SZ)) &
+			       SWRM_MCP_SLV_STATUS_MASK;
+		if (recheck_slot != SDW_SLAVE_ATTACHED ||
+		    match->dev_num != 0 ||
+		    match->status != SDW_SLAVE_UNATTACHED)
+			continue;
+
+		qcom_swrm_set_slave_dev_num(bus, match, i);
+		qcom_swrm_get_device_status(ctrl);
+		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+	}
+}
+
 static irqreturn_t qcom_swrm_wake_irq_handler(int irq, void *dev_id)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_id;
@@ -2015,6 +2082,10 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 
 	wait_for_completion_timeout(&ctrl->enumeration,
 				    msecs_to_jiffies(TIMEOUT_MS));
+	/* Serialize reconciliation with the status handler. */
+	disable_irq(ctrl->irq);
+	swrm_reconcile_slaves(ctrl);
+	enable_irq(ctrl->irq);
 	ret = qcom_swrm_register_dais(ctrl);
 	if (ret)
 		goto err_master_add;

-- 
2.34.1

