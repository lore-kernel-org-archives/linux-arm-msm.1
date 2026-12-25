Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241114;
	b=5n2Scq3iCyND5Z1rBiDZlB0DYNXEOPYkMpiShWhdw9YVbSYt2tZnem9CRNheCXOFXVxt
	 9GypPy4QAXus96uLpnm0BbZyk6fYgy980qIa0whYV6KI6bQjI8heELaUImiQa71Z39JzB
	 uWLuhbuogSjmyMcoqfhgoN/z9sGMikui5Q45f1+tDLgPQlflQClRJtaLPNceLD8ZkXfou
	 wG00v9gZkSfNrXDMkdKV/1QC2kRwca18JyGHV5Iu8x5q5FgGgPM4JguGGxxPiOZvlsWz1
	 z0tdrqnHafjHgDBNCezDhREHmvcbewM99u/cG58Bs/1hYku6CT1YsDRssmwswHHcGgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dMlnILIHWfbOi93EwIwdYXe+YSZvMFgZF+citP2ubi8=;
	b=1mzHooODI5bHYYB05IExWQt+hC4sgyfUE5EWHMMwwDWx+TcDtzYrKuxlP6UOK0iiDQS5
	 26p5G/W3KgimWZh8ZQ+CEg6HZCOKOSDw76WfWH/g0oburPFptLKahnCvREHz5ki1be/+R
	 EPBEqMNYmIrn46elCST6ICiBVMrI0QltjFB7QhftTfEzzGAavXNq55nZvjUJCSOnVRXoH
	 HY7s4tpF3HAu+Yj0iChko0SMt5rarLt2fLSDozP0xY5OgKopg2clWZfyR5+jLRmsPpbkh
	 y5vVAirUh+ydWKccgfoGQ2FVMVU+6X7xaTxuuOCMfRHtecXuTEMFd66xslfYaNkQLXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF8V0u9c;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1460E606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1460E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF8V0u9c
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1072537f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241112; x=1798845912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dMlnILIHWfbOi93EwIwdYXe+YSZvMFgZF+citP2ubi8=;
        b=DF8V0u9cURnSTXWK1snHDihoKZhJZMhErKpab+pf+UXa9dFFA4SgBpds+K8R5mATOB
         k732DZMAm3YGjnV9MltpMnu7+jJhxUnvBlbWaswdqZ2uGJ+Unb8PFyrooVqUoKrcHiXp
         0Q4wpDZg9g9p8yeOYk8PZ+uEr/NCMY4lokIIQHF4Pohur9SptPBUIz2gyuiYd67FfUhJ
         6kdMbBnxXY+Mg5nZYkigS17nzdnenPSNo5FZaaAvjMPbLcvHY5aclFRvgfNMNomKf5UA
         /qntddi0BdP+kH3NSCp5GMuKXZ+VCh4abq7PaQI2scognSG+E7gsabOcsYBkY12nzYTj
         j+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241112; x=1798845912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dMlnILIHWfbOi93EwIwdYXe+YSZvMFgZF+citP2ubi8=;
        b=r4OolRRS5oeO/dnMDrSOS2n46qfP9YttL2sfyI6QAIlqqAYxi7HKkodd74BQqhgZ8O
         wpYmjYoQTQsCWgC6jVHhipmYdGtbWkSEAyt2ErpLtIWvV7jGxqgEG+3dUsnuxTdm/kpm
         rl4trMZD8IT5076W6MIaBKPW0G+6sV46Ntvaz40LSjt4yYO+F3cA5MHj6nulefu+tKOn
         AZ9P312zHX2AUbaYaqZrJTamvWGDcMcu/NrmJv7vhAxZAczdnIFrdlmgUAMOXzQ/Jv+n
         IAplV9+BstVFvB08ebYRRrdVJr1w/8Khq2NE8mP8l1j2NA7CAmm7owS+p88o7EcakGR9
         p1Qg==
X-Forwarded-Encrypted: i=1; AL+hErEsPDaopIfmha3GNxeJYvRXT9S0OhWvWWR+LoD3r6d6YpfHN9kGaHz64LZnf8RD0qJpvQCFEHSolC1OX7p5@vger.kernel.org
X-Gm-Message-State: AB4q+uGcz+9fWyhN3fhJgjIUqOBspdbUTRyNnUL5rSlZz/9quCSVliS3
	9cw7YiINsWJK301XsDD+4UbMnk4lQCNVH5U1nsihTcelr8F/HEX3suU=
X-Gm-Gg: AZFdTZcbgCkrTg8IWJQt+BSADqNAiVcJsz6oXA8/EKcm8afCCmT8I53scp9J2IRGH7c
	7hr3SusRe3Sm10cq7kUZh33MEKl2QrLt2Cg922xW/Ah1GB5eQs3LqF/8rXMZZUxXIrDK8RqXns4
	RYh6wLIN7OnZk9KnLjltH/0Ix52GKHP3VlacGG9xTB2lK6KduxKrCjZ4X84zM/neC2f8KbdXApR
	v54pGK8fc9tSyaqe/HkrlD8g7co7WoUXxq9BfTbn3MoCHmff8jZ1W2SOVRkUa3FSxRtgNi0vGAt
	+5fD+qS+Ui7wW3oi/FCfR2Y4wHfhjk0+5LX8foLMq16uVgmB+YjDuhEEa3yULW8TbtBf9Ov4Zqi
	UfrkivylJvUEvyhRw5bxLQFMjqZoG+5UtOFc2DKPgOjUXC70/JSrzeMoJe7aBSoTadCSV16TuSf
	f2N5t6Iks1Z6jGbDo6N72WVnjRKAcunVPQ7w7zS1goDIbChNCJryxaUXgZfWoI0s02YgJKs804H
	Jc2BxUveualDAVOHKcn3zz5jw8SMv8+htgR3Ol2ibUOjvLV02Dz2DnkJDTQpKNdSkt1tHrrrQLv
	xBk7xmCNOgZ89+Ei2zJnf/x17z7fyB4rNv9AqrAwZwpYVtmg5z55nUP/QZ8m5Xv/Dx+C6zDpqRe
	kULmgGG+tO+3WKlZ44A==
X-Received: by 2002:a05:6000:1849:b0:4f0:e68f:e2ce with SMTP id ffacd0b85a97d-4f0e68fe4c5mr21168507f8f.48.1798241112330;
        Fri, 25 Dec 2026 15:25:12 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:11 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephen Boyd <swboyd@chromium.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 1/5] drm/msm/dp: configure voltage swing and pre-emphasis for all active lanes
Date: Sat, 26 Dec 2026 00:24:41 +0100
Message-ID: <20261225232445.23102-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_ctrl_set_vx_px() only populated voltage[0] and pre[0] in struct
phy_configure_opts_dp and relied on phy_opts->dp.lanes and
phy_opts->dp.link_rate remaining unchanged since
msm_dp_ctrl_enable_mainlink_clocks(), which leaves them stale if link
parameters change during link maintenance (e.g. DP_TEST_LINK_TRAINING).

Populate phy_opts->dp.lanes and phy_opts->dp.link_rate from the active
link parameters and program voltage swing and pre-emphasis across all
active lanes to match the generic PHY DP configuration contract.

Fixes: 937f941ca06f ("drm/msm/dp: Use qmp phy for DP PLL and PHY")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index c10f77486c9c..c67c174e66a5 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1528,13 +1528,18 @@ static int msm_dp_ctrl_wait4video_ready(struct msm_dp_ctrl_private *ctrl)
 }
 
 static int msm_dp_ctrl_set_vx_px(struct msm_dp_ctrl_private *ctrl,
-			     u8 v_level, u8 p_level)
+				 u8 v_level, u8 p_level)
 {
 	union phy_configure_opts *phy_opts = &ctrl->phy_opts;
+	int i;
+
+	phy_opts->dp.lanes = ctrl->link->link_params.num_lanes;
+	phy_opts->dp.link_rate = ctrl->link->link_params.rate / 100;
 
-	/* TODO: Update for all lanes instead of just first one */
-	phy_opts->dp.voltage[0] = v_level;
-	phy_opts->dp.pre[0] = p_level;
+	for (i = 0; i < phy_opts->dp.lanes; i++) {
+		phy_opts->dp.voltage[i] = v_level;
+		phy_opts->dp.pre[i] = p_level;
+	}
 	phy_opts->dp.set_voltages = 1;
 	phy_configure(ctrl->phy, phy_opts);
 	phy_opts->dp.set_voltages = 0;
-- 
2.50.1

