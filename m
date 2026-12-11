Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008037;
	b=HiQBPgOyn9Gmul/ov/EsMnDfrptTH7EGUA/oZWSmUC2PDyTAEU6ahXfzeTVzdwqcm/AB
	 gHJMHpesssDsm6FvUixTNSVcUe3m3NbQ+HVjNmt1chmBWLUi1dfyr1T2JirjcbpdZa/2Q
	 Sr9vcYhn17EWsYIrZCYMR3nmhkIRWbVZ16vzmwutsU/fcKtc/ILuJorVqNYNfGwi5n/Wd
	 UL2KhKkPQTF/3PCLtmOv++uOkU7OycjFBrj/b2Y9Y9K7GWz/5CNhWqrOQRvpw7r9LYE8+
	 GlcUMWokK+M+Ap36M1cEGOdC8VzyuKOyh1oSFwYCdT/Hn4Xov1qm7ByJxex0Ry6FhAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wq7mauBlQkO4ksJlhK5t4T21fUwzJZikFwECS+K4R30=;
	b=Hr2S5H49gjQdInFQozsfz3AMXh6Gv4kmyfcHo0QGCmoPKeHh18HDrTWbUS+bzV65BAc9
	 DC3w+JSq7DiyrEOx1yQdA1xxq3mK5EAPzNyjxhjdilPZrKD1VTEoU/oirxsVTGlrhLOsb
	 m+4+WyK6M5fnjGTDoRoyg9Dl1fzElcVOxmR6a1oz6qGeYp+OsZ8F52GHFzr4OnQwFsA39
	 j3ml0TTuHHMSRzPc4vP/tWvMNWDQtj6nDndxaKemA77XUuc8Arq9p79Kq7Ea8DTfV9vRk
	 t3e9+oGjaq/ypvbBZrCMBXPZpWJztukGPY6mKKDGMhDdWMXi4udJDp55+5kiyY9rJJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Y/7SchLu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gv3jKe4s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2BB606A680
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2BB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y/7SchLu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gv3jKe4s
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvLIm3192389
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:53:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wq7mauBlQkO4ksJlhK5t4T21fUwzJZikFwECS+K4R30=; b=Y/7SchLudtmLuvUN
	yCCxhGlu3CbvSJv4Y+Kix4CclRa6e55I5NfLI9t/4puuk66SkXnVWVi/BKPeARzr
	DWEKOD+uiKVIT15MNAnv7F6YGQVxlC5aYAzfVQlm3hMUB53xDQmSrNt4jhYeFE++
	UwlDIGIbdoR53XMJtmAZxCpIzeyTsgE0wZwrrxw7SaYTa07egig+7gV053r5nxgW
	5l6BvfgEsnjGSGqYlB9X2/kgFurCpuGRP7oPfQlXsuQd9Atond7KdZYrXuPq+N1D
	tG/XBTfhvyc+GP+mxW9OV8zRsbQ5BuntHuzYcbjXvTyjQ9D7DjGqHet0HBjR6R7v
	BeKG3w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbbf6q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:53:55 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f045e399acso12618155ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008035; x=1797612835; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wq7mauBlQkO4ksJlhK5t4T21fUwzJZikFwECS+K4R30=;
        b=Gv3jKe4sBHPm5NCVJpu9yYlQ1GbcNxtC9/lA/7mxtqeuVmeR3HhRQ3hWrF4GoWmqnV
         zuXF254I2BCyYlLC9PzmFp/S1bM1fUHiqJlqWuiBp9sXZlz/r4VhMbYUVfuV5ckEXLDi
         ld5IgWy7JXzpe6gC9Yd/c3j2abM8x+caSNzxnW5c+BYEfqt3AJP4Lgc74C5gzprN7mnE
         h85v91CKEdTA4+RpvS9R8oMm530iK23/h8ehfTs0j5d00NyMjr+Oy34jFJzZijVe4CWM
         rX7/gxGRge+7Y8vPZWIdo/hC+rz2tYAYHZWbWx7/gHLjDuhM/jhlve8nfmfugKr/GJRZ
         acuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008035; x=1797612835;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wq7mauBlQkO4ksJlhK5t4T21fUwzJZikFwECS+K4R30=;
        b=NTOAIizSUacUM7P2mjZhFB2ojdrv9aLNbqj7b1Mcq/Y6UduVa5amBIoTm/LWugvWbC
         liWzlV6TQEJtfN8/pmwjVvzFS6O8NhGaJIwLhEzH5KKRd+2CBnkjEHV0e/vEgKsPe9xR
         FSNuZ2Q9kE2JqG8htZ82OtdbAwBbCc2ALJ3APtiQQHi+PFdzJVT2oNJXNzv1c1GgrA+H
         2UMi5v13+kIA8vSPZmbqaodEileqjYbX3R7lm3J/RoY9S43MKfksxbTVHQyvQhauvydW
         6SwZ3nrujPKmFvcsKGJbGVeB1bDqaEYAxEqcInY0BLyjbW/dO954GmjpwJvLiXnswlu3
         zOkQ==
X-Forwarded-Encrypted: i=1; AL+hErFYxi+9Eyzhok0yCHX6MH/Q6FOKnty89xr8tCqOjb9C8YiOqhp+5+YSvviZAfXV4IVQKSmTk8u0mvmMyTNM@vger.kernel.org
X-Gm-Message-State: AB4q+uEMPBRFdpfBjCUYfBI8BAt53VY4HKO76dkT/BaKdyaQnekt2qda
	y9ORanZ6Z1khTlVAecBn1Wo/bjf2FCTHj/AKZHy/u3abL3gOqOVS9G2gXq60a3vYwyIrykx5fZD
	A11vYssjxyJ1hp3JhTj6pjZyVZpgKuU4IfT59nV44XnHdEuUphsMs8xc50vRgG/AOMRGW
X-Gm-Gg: AZFdTZdcqL4eeM6eHtOqwjgfgLnNd2s/KWDyJJNVmtTOt4j43zRx3WymmV4+50sEjuD
	kldn9jjTIfvl+s9cCKs8Z8AF0gLhcanqJ27rR8X4Pry86N9ssnDIA1YVxYmAW7Qs38itmk/YMdr
	n0sORWF5JbtIVvPZAtulU0I19rnSvS82N+WoqRMjudHYl2Mu/w/9v07IAxDhXDWtQJtZl741nv3
	tUSz5GAOX5XayOoGq/26C241YsqSZAyADH3Z5RYXNlS2jnhAfo+HvDjiMMTRGUx7TMC8ETr7elK
	8JZEAWMBDdjieIsKvLvuC0zCM0L47AQ66O+iwaqZA2eRsOae1jjMC55XqmmOwXpXnNPDzUQLaZA
	xHc8BOstV6hoHbEjsWx48dgBbjtIb/4VKCrIkIJrvczDp3Kd5hJixGK/u554mU/bX/zVDDqamyM
	RfZJZfRNY=
X-Received: by 2002:a17:90a:1188:b0:3b8:bab0:86da with SMTP id 98e67ed59e1d1-3b8bab08766mr1867089a91.8.1797008034743;
        Fri, 11 Dec 2026 08:53:54 -0800 (PST)
X-Received: by 2002:a17:90a:1188:b0:3b8:bab0:86da with SMTP id 98e67ed59e1d1-3b8bab08766mr1867075a91.8.1797008034177;
        Fri, 11 Dec 2026 08:53:54 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm4648412a91.9.2026.12.11.08.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:53:53 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 22:23:20 +0530
Subject: [PATCH v5 2/2] dmaengine: qcom: gpi: Convert dev_dbg() calls to
 tracepoints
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
Message-Id: <20261211-add-trace-support-gpio-v5-2-31625ab8bd10@oss.qualcomm.com>
References: <20261211-add-trace-support-gpio-v5-0-31625ab8bd10@oss.qualcomm.com>
In-Reply-To: <20261211-add-trace-support-gpio-v5-0-31625ab8bd10@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Steven Rostedt <rostedt@goodmis.org>,
        Masami Hiramatsu <mhiramat@kernel.org>,
        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com,
        linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008021; l=7514;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=HipDGJBrOhgOZeYukfmhHQw8quBEYzHspB2xVfI7gz0=;
 b=ViQQG1oPtmzm6nu3TxHUTJJyAY7LHpgqXmblulK2uiiLbzD3jFa8wZJPXVLgxuojcAVoTMoJz
 LHAy7ZjOPMvDoU/rr9UUsxIUqDLxSEu4Hg9MCuiyLqxt4MOwfaLlfly
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX39gj18RqQgOb
 o4sPe1Q9CArmY0pH4rLBNyguDKpqct8C2TzKqETRrpx8VXzmzPxsJfMqzKneTSiOGpHYj1+goVU
 l3b1ZqSZJi2S5wqSGuGBE2FGRio4NmQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX6ooLpbGYsu8T
 0x5PKUjm5wubwGU2LNvAu7E/WynpaqzXDNrYysILxztGjUgdsVZ1KUQOws3iiZE09HCib1NWqqS
 vqkRcdulaT5Yk10N0s8XVBmoL4rGdXGTMscpm3D6Tpd4dGVal2BBr5i8rPaYZZWGJzC8og0HtV1
 FYzW1NXPaFEVHKJUR4ofQgyPFVl7HV+HycsMxlvmGMyPg3wv+QEFD8oTbK/bJhO7l+xY/PjsEDg
 VKaWDODG3hL16F7CcI3o/hWKK4Gsngbjpe3fjC8F5QX+2t/nQTgxNGbVgLpnRT1bklKdwZeZOKr
 ZtNoOBVq+oJ3jGxzlb8Kt3wMQJjx9ILbrJhZXFcDLS5CiL+GyxNncDq54RLB+YjLD/GG3FpeSCz
 S/DcdB1nAx+/TsdAyVygPRmkWq3sQ+OOfr8rFGW2d8Ka24ijequHO9O3YPePcYC6LhHcaVt4qAa
 wSr02BIzBxwHn6yUQZQ==
X-Proofpoint-ORIG-GUID: Ug4APMoBCtD-hqCjIfTvz5Ryxzu8-Gpo
X-Proofpoint-GUID: Ug4APMoBCtD-hqCjIfTvz5Ryxzu8-Gpo
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c2aa3 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=aSNI5RSwOxee8bqK_isA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

Replace the remaining dev_dbg() based debug logging in the GPI DMA
driver with the qcom_gpi tracepoints, providing structured runtime
visibility into GPI DMA behavior without requiring invasive debug
patches. dev_err() calls are left untouched.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/dma/qcom/gpi.c | 60 ++++++++++++++------------------------------------
 1 file changed, 17 insertions(+), 43 deletions(-)

diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
index 3bd1e556a317..7124e4886586 100644
--- a/drivers/dma/qcom/gpi.c
+++ b/drivers/dma/qcom/gpi.c
@@ -684,8 +684,6 @@ static int gpi_send_cmd(struct gpii *gpii, struct gchan *gchan,
 	if (IS_CHAN_CMD(gpi_cmd))
 		chid = gchan->chid;
 
-	dev_dbg(gpii->gpi_dev->dev,
-		"sending cmd: %s:%u\n", TO_GPI_CMD_STR(gpi_cmd), chid);
 	trace_gpi_send_cmd(gpii->gpi_dev->dev, chid, gpi_cmd, TO_GPI_CMD_STR(gpi_cmd));
 
 	/* send opcode and wait for completion */
@@ -797,7 +795,7 @@ static void gpi_process_gen_err_irq(struct gpii *gpii)
 	u32 irq_stts = gpi_read_reg(gpii, gpii->regs + offset);
 
 	/* clear the status */
-	dev_dbg(gpii->gpi_dev->dev, "irq_stts:0x%x\n", irq_stts);
+	trace_gpi_gen_err_irq(gpii->gpi_dev->dev, gpii_id, irq_stts);
 
 	/* Clear the register */
 	offset = GPII_n_CNTXT_GPII_IRQ_CLR_OFFS(gpii_id);
@@ -866,8 +864,6 @@ static irqreturn_t gpi_handle_irq(int irq, void *data)
 			u32 ev_state;
 			u32 ev_ch_irq;
 
-			dev_dbg(gpii->gpi_dev->dev,
-				"processing EV CTRL interrupt\n");
 			offset = GPII_n_CNTXT_SRC_EV_CH_IRQ_OFFS(gpii_id);
 			ev_ch_irq = gpi_read_reg(gpii, gpii->regs + offset);
 
@@ -887,15 +883,15 @@ static irqreturn_t gpi_handle_irq(int irq, void *data)
 				ev_state = DEFAULT_EV_CH_STATE;
 
 			gpii->ev_state = ev_state;
-			dev_dbg(gpii->gpi_dev->dev, "setting EV state to %s\n",
-				TO_GPI_EV_STATE_STR(gpii->ev_state));
+			trace_gpi_ev_ctrl_irq(gpii->gpi_dev->dev, gpii_id, ev_ch_irq,
+					      gpii->ev_state,
+					      TO_GPI_EV_STATE_STR(gpii->ev_state));
 			complete_all(&gpii->cmd_completion);
 			type &= ~(GPII_n_CNTXT_TYPE_IRQ_MSK_EV_CTRL);
 		}
 
 		/* channel control irq */
 		if (type & GPII_n_CNTXT_TYPE_IRQ_MSK_CH_CTRL) {
-			dev_dbg(gpii->gpi_dev->dev, "process CH CTRL interrupts\n");
 			gpi_process_ch_ctrl_irq(gpii);
 			type &= ~(GPII_n_CNTXT_TYPE_IRQ_MSK_CH_CTRL);
 		}
@@ -945,17 +941,10 @@ static void gpi_process_imed_data_event(struct gchan *gchan,
 		struct gpi_tre *gpi_tre;
 
 		spin_unlock_irqrestore(&gchan->vc.lock, flags);
-		dev_dbg(gpii->gpi_dev->dev, "event without a pending descriptor!\n");
 		gpi_ere = (struct gpi_ere *)imed_event;
-		dev_dbg(gpii->gpi_dev->dev,
-			"Event: %08x %08x %08x %08x\n",
-			gpi_ere->dword[0], gpi_ere->dword[1],
-			gpi_ere->dword[2], gpi_ere->dword[3]);
 		gpi_tre = tre;
-		dev_dbg(gpii->gpi_dev->dev,
-			"Pending TRE: %08x %08x %08x %08x\n",
-			gpi_tre->dword[0], gpi_tre->dword[1],
-			gpi_tre->dword[2], gpi_tre->dword[3]);
+		trace_gpi_ev_no_desc(gpii->gpi_dev->dev, imed_event->chid,
+				     gpi_ere->dword, gpi_tre->dword);
 		return;
 	}
 	gpi_desc = to_gpi_desc(vd);
@@ -1071,11 +1060,10 @@ static void gpi_process_xfer_compl_event(struct gchan *gchan,
 		dev_err(gpii->gpi_dev->dev, "Error in Transaction\n");
 		result.result = DMA_TRANS_ABORTED;
 	} else {
-		dev_dbg(gpii->gpi_dev->dev, "Transaction Success\n");
 		result.result = DMA_TRANS_NOERROR;
 	}
 	result.residue = gpi_desc->len - compl_event->length;
-	dev_dbg(gpii->gpi_dev->dev, "Residue %d\n", result.residue);
+	trace_gpi_xfer_result(gpii->gpi_dev->dev, chid, result.result, result.residue);
 
 	dma_cookie_complete(&vd->tx);
 	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
@@ -1107,11 +1095,8 @@ static void gpi_process_events(struct gpii *gpii)
 			chid = gpi_event->xfer_compl_event.chid;
 			type = gpi_event->xfer_compl_event.type;
 
-			dev_dbg(gpii->gpi_dev->dev,
-				"Event: CHID:%u, type:%x %08x %08x %08x %08x\n",
-				chid, type, gpi_event->gpi_ere.dword[0],
-				gpi_event->gpi_ere.dword[1], gpi_event->gpi_ere.dword[2],
-				gpi_event->gpi_ere.dword[3]);
+			trace_gpi_process_event(gpii->gpi_dev->dev, chid, type,
+						gpi_event->gpi_ere.dword);
 
 			switch (type) {
 			case XFER_COMPLETE_EV_TYPE:
@@ -1120,7 +1105,6 @@ static void gpi_process_events(struct gpii *gpii)
 							     &gpi_event->xfer_compl_event);
 				break;
 			case STALE_EV_TYPE:
-				dev_dbg(gpii->gpi_dev->dev, "stale event, not processing\n");
 				break;
 			case IMMEDIATE_DATA_EV_TYPE:
 				gchan = &gpii->gchan[chid];
@@ -1128,11 +1112,7 @@ static void gpi_process_events(struct gpii *gpii)
 							    &gpi_event->immediate_data_event);
 				break;
 			case QUP_NOTIF_EV_TYPE:
-				dev_dbg(gpii->gpi_dev->dev, "QUP_NOTIF_EV_TYPE\n");
 				break;
-			default:
-				dev_dbg(gpii->gpi_dev->dev,
-					"not supported event type:0x%x\n", type);
 			}
 			gpi_ring_recycle_ev_element(ev_ring);
 		}
@@ -1416,10 +1396,8 @@ static int gpi_alloc_ring(struct gpi_ring *ring, u32 elements,
 		bit++;
 	len = 1 << bit;
 	ring->alloc_size = (len + (len - 1));
-	dev_dbg(gpii->gpi_dev->dev,
-		"#el:%u el_size:%u len:%u actual_len:%llu alloc_size:%zu\n",
-		  elements, el_size, (elements * el_size), len,
-		  ring->alloc_size);
+	trace_gpi_alloc_ring(gpii->gpi_dev->dev, elements, el_size,
+			     (elements * el_size), len, ring->alloc_size);
 
 	ring->pre_aligned = dma_alloc_coherent(gpii->gpi_dev->dev,
 					       ring->alloc_size,
@@ -1444,10 +1422,8 @@ static int gpi_alloc_ring(struct gpi_ring *ring, u32 elements,
 	/* update to other cores */
 	smp_wmb();
 
-	dev_dbg(gpii->gpi_dev->dev,
-		"phy_pre:%pad phy_alig:%pa len:%u el_size:%u elements:%u\n",
-		&ring->dma_handle, &ring->phys_addr, ring->len,
-		ring->el_size, ring->elements);
+	trace_gpi_ring_info(gpii->gpi_dev->dev, ring->dma_handle, ring->phys_addr,
+			    ring->len, ring->el_size, ring->elements);
 
 	return 0;
 }
@@ -1549,7 +1525,7 @@ static int gpi_pause(struct dma_chan *chan)
 	 * client needs to call pause only once
 	 */
 	if (gpii->pm_state == PAUSE_STATE) {
-		dev_dbg(gpii->gpi_dev->dev, "channel is already paused\n");
+		trace_gpi_already_state(gpii->gpi_dev->dev, gpii->gpii_id, gpii->pm_state);
 		mutex_unlock(&gpii->ctrl_lock);
 		return 0;
 	}
@@ -1585,7 +1561,7 @@ static int gpi_resume(struct dma_chan *chan)
 
 	mutex_lock(&gpii->ctrl_lock);
 	if (gpii->pm_state == ACTIVE_STATE) {
-		dev_dbg(gpii->gpi_dev->dev, "channel is already active\n");
+		trace_gpi_already_state(gpii->gpi_dev->dev, gpii->gpii_id, gpii->pm_state);
 		mutex_unlock(&gpii->ctrl_lock);
 		return 0;
 	}
@@ -1712,8 +1688,7 @@ static int gpi_create_i2c_tre(struct gchan *chan, struct gpi_desc *desc,
 	}
 
 	for (i = 0; i < tre_idx; i++)
-		dev_dbg(dev, "TRE:%d %x:%x:%x:%x\n", i, desc->tre[i].dword[0],
-			desc->tre[i].dword[1], desc->tre[i].dword[2], desc->tre[i].dword[3]);
+		trace_gpi_tre(dev, chan->chid, i, desc->tre[i].dword);
 
 	return tre_idx;
 }
@@ -1806,8 +1781,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
 					 TRE_FLAGS_IEOT);
 
 	for (i = 0; i < tre_idx; i++)
-		dev_dbg(dev, "TRE:%d %x:%x:%x:%x\n", i, desc->tre[i].dword[0],
-			desc->tre[i].dword[1], desc->tre[i].dword[2], desc->tre[i].dword[3]);
+		trace_gpi_tre(dev, chan->chid, i, desc->tre[i].dword);
 
 	return tre_idx;
 }

-- 
2.34.1

