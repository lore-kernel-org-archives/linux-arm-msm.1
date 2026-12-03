Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294610;
	b=AqFr3gP42tTZhx5qbqWiFJxnwwSyx9Ka5vgwEPPg8azCJELG76piGE3TVFZHbeXMlHYP
	 V8mSUeLtEMybQomg6i1JNEw+6FaCrzkQ3/BDa0xnP11OMwhN8Pb9et7ymyzMgnrY+CVU4
	 iXyI3U25hCY0JzGc24js+Wuk1zwAyv6eK4gyYdFR5kTqnt45oaEmXbTdzmPXcxlu9RTBK
	 c0K4Is2m0sFwP587OdUWAVcd+mGVk5QicIMF0PyOHSl1ECu2tIA59P3uHXlIbGlclDDs1
	 0nLY7+5eRsUssl6C4fXYQ4waOvZkPrE5FbfEWnE6ZPOhOUA3aoykb5IxuajLHlgOuSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DW9gM+gtKVHSCBIqXimRJjK7iVWnUX/DftZfWWaSW2o=;
	b=I/WgA0YE0lLJh6mdR/lqpDKSKuigz1uLzqCZDQfs0oDfDICkjEMm3K94HR4pSeKR0u0N
	 maNsL2eWv+vVK/3ZZwAaiIJ3OxtFSgLkUSJzjXQoUkUkIOvRgYRFTJ2BJFF6pDeAArr9r
	 UVCI1NopK3e4ljnfGxcrnKijCPqZY2fhSpvQVPeQEKmvJCDAV+UhtQzwwArPOJTLN4BIY
	 G/dM3sdoIELfM5HFUasDUzStCUd7J2Ba1B3CRzzRBJR2Xj2nNNRLDmJDpAiDfg6BvVTdN
	 MA0vj4TLze8ZWfR4rPHr43ZYqgMLpqTJi8eFq/GtqaA0CA/x22orU9hr1nKMzCxsFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bz+s4gcV;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB83606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB83606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bz+s4gcV
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff2407bc9so434291fa.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294607; x=1796899407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DW9gM+gtKVHSCBIqXimRJjK7iVWnUX/DftZfWWaSW2o=;
        b=Bz+s4gcVNkcUxap/PcSiye7YuCOzukmlPvilYC5eWfU/I9yEnn6yn32UVXXe3iRDzX
         mHH0sbkUWMbOCLdR9MOAyZFUeMqMO+upIbz2IFozE9FnMSgHtdYdcXGjLFpK+j2RTFP8
         DvpaE7QuvWZ820QkO+m9Wra7DjNKKl4ORchROj2JEhnxBk2vljsRX4hKEhjIrxhrsmH3
         oWgyf1Ks0Hc1USskHUwdlvGEyOXIta7jX8mmMad6Ykq/2+Wdwrnb0CLWC/RtgSjNP94b
         yWcV+13VSh2rYJnAvZbEAejJ6TnFsaX5NBUIU8qsnFpWaYR+JaHtqQJRJ/+nzew+D7ML
         t8nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294607; x=1796899407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DW9gM+gtKVHSCBIqXimRJjK7iVWnUX/DftZfWWaSW2o=;
        b=w0GqEkrFMVhcZYY8SsALhl9jziL7x8V1Yg1nmhwWHQLRcF8qa+8+M06dWB1L9bEYEp
         74Vvg1txLolNgMktzpeG7obkCzaXsCI+1AaJ2oVlu/p7pFr3OwgQfwi0QYopukIN5rNF
         3geH3nxMwEZdwS4eopnDLMiRh54BXHNg5z2VM5pcWo7OJeRnXHk+qqblhZdV/MPxN47N
         GxaeOv3JYurfgu/NxCd8dbkOxqQqRK9ao+UBsX7Gu/azAqZns8CEg3eXSudpHA8MtDby
         oho1ryflWtr3fTBiFFbjzulYzPY+xaZ8HGB4PC2iDPtl++i2ck10cFImgm7MGlntb+/U
         fJjQ==
X-Forwarded-Encrypted: i=1; AL+hErHS0SI5y+2pDM1x5S9wjT0cSVY5FFCQA6FArBIX3XNIIjpHvx5JI5JinKyDz+d3JhesTaAWqNtvN9MbB0rA@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hx8W9eMk8LkYvwOr9GhA9jpFbe2valRXW1X9TJ7EX2qHNamt1
	HdEDq7EUVuIDjKFxl7VxV0E0vaxyeInOXcmG4F6zrFixEoz7hz7KR8k9onoBfOxKlyQ=
X-Gm-Gg: AZFdTZeF8pBbHYpUQscn7C5ER851XWXOQo7u4xTzOKINTCIDPT4P3qSyEEbFkpN2bvo
	BOQY/nuQLBYdXJVpxh6+mmheO7HYswnPNZk+6N4HY1/yv+YB5UR0ubg1PANMgdprxP7yZNz1f78
	/8boEoWlAirgk5ImWUsc3cwTeXqezBf9gBmjwXsbmxlGjutclICjgTBTaA2hGtxOKJ/vLg2Ej7Z
	wEQKltvtM4GakAEtx3811v51TQO7eLgKT9IgtalyPy6m5nL5gF2Ws7+ax6WMVkZUBZw7PRI2355
	MFKfyzP2p9aDZfpobUMP5jndA0oRcw2Uc1wqlAXOZZK7T7eNlFNTgtEZqF8q+zzXj8JjwWKqIgo
	6yxTzFCn8CJ2E+b6l2vgdzlBMzk66WImedimc8dGL9kTdf99IZYzrxnuAFES4cNN3QbBPgellrc
	0msWGi3kwa0iZjVUb3Srh5YKXZUYPoAnusZ1THi+HNr8ydFiFewRoeSq2uIXQty45SkLhRhksc2
	y/kf+hREFeTjB8ZXcApCTdOiqzkq9gORElvnIX6hrtrsmlQI49kVIVt6RZGggLWaDhSV7aD1BEp
	mQ5Xdq+vtH5jZTw5pAt5WxSdzGk6mYISCYSxGqlnTBrdRgtiewpMYy+pK28ZzSUqiuhBBBs=
X-Received: by 2002:a05:6512:3991:b0:5c3:3a8b:9e9 with SMTP id 2adb3069b0e04-5c37b3181f3mr538754e87.4.1796294607109;
        Thu, 03 Dec 2026 02:43:27 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf3392fsm10638938e87.9.2026.12.03.02.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:26 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>,
	Nitin Rawat <quic_nitirawa@quicinc.com>,
	Can Guo <quic_cang@quicinc.com>,
	Vinod Koul <vkoul@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: ufs: qcom: Keep the PHY powered while the link is active
Date: Thu,  3 Dec 2026 12:43:15 +0200
Message-ID: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
X-Mailer: git-send-email 2.53.0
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

Since commit 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off
calls"), ufs_qcom_setup_clocks() powers the PHY off whenever the host
clocks are turned off. With the PM levels that keep the link active
(rpm_lvl and spm_lvl 0 and 2), ufshcd_suspend() turns the clocks off
after the W-LUN suspended with the link still active, so the link is
lost. On SM8650 no request completes after the next resume until the
host is reset, and every access after a runtime suspend stalls for
8 to 11 seconds.

Power the PHY off and on only when the link is not active, as it is
already done for the device reference clock.

Fixes: 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off calls")
Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
---
 drivers/ufs/host/ufs-qcom.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..cdde7a363d64 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -1499,21 +1499,23 @@ static int ufs_qcom_setup_clocks(struct ufs_hba *hba, bool on,
 			if (!ufs_qcom_is_link_active(hba)) {
 				/* disable device ref_clk */
 				ufs_qcom_dev_ref_clk_ctrl(host, false);
-			}
 
-			err = phy_power_off(phy);
-			if (err) {
-				dev_err(hba->dev, "phy power off failed, ret=%d\n", err);
-				return err;
+				err = phy_power_off(phy);
+				if (err) {
+					dev_err(hba->dev, "phy power off failed, ret=%d\n", err);
+					return err;
+				}
 			}
 		}
 		break;
 	case POST_CHANGE:
 		if (on) {
-			err = phy_power_on(phy);
-			if (err) {
-				dev_err(hba->dev, "phy power on failed, ret = %d\n", err);
-				return err;
+			if (!ufs_qcom_is_link_active(hba)) {
+				err = phy_power_on(phy);
+				if (err) {
+					dev_err(hba->dev, "phy power on failed, ret = %d\n", err);
+					return err;
+				}
 			}
 
 			/* enable the device ref clock for HS mode*/
-- 
2.53.0

