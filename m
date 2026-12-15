Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338177;
	b=oiVXUS1TMFpSGtumlK+TeQLxzXr0cSsZpn13/cAd5kLSf07kwIE/IMYerma8090cee3q
	 QlIzV9a4A7xrQApUnOfJdzIPRPnnhlR8FpGezpfYWHaCaLVxVRyfJdxhiUn/v4q+FxzF+
	 QDKaEPoRnaNXE0CZcSpaJjN3FKGP72A/iSdK0XYlUywhiwDtzORrnDzW9GYlIzPYQzHra
	 Xr6uGHuWR59XWH2naUFxajj/iG1UMxm4s3PRo7Z5SGCUs+8POa3YAza1T98TUjX+JNdWn
	 sb387RrftIL6L+mo0wN1kBHE0Q41mahCK14Zn5OBKl6hs1lEAHZIwB5XX1j9Uid6gmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338177;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:DKIM-Signature:Received-SPF:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=O0oNFRyWQhuiIeWJJMl0DN5coa5AzTyZc0RCYZn14hg=;
	b=ITpYxufDjqUz/axFp613/iCGZzs5t7mcilGXWthf8SkApygTV+pDZiiVZPvce2UW56uL
	 hNCpVwQVikFMiTQQnSPEAxBQoYylrOMzbss9iijuAc+ClD5KZlHZMz7i27WuJn8ysNM5t
	 F7As9wGnj1w5FLFJzhcrrk+szW+qqQT9iOYejS9XRrzZgCrv5QkKYoiawcOvVKA8w/z5Z
	 7dEdgmgsifCHHV44q0pvwEKg7LbjS2QLqS9TyOvc9b2nK+dFUazN4kRbXtegrq7/7jvZv
	 Ci4FE3ZpfJsaf/lx4yB92upqxE/PewOwK+7CESHbx1NBKhKQJ1yFrynMIJVuIi2xfxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mowerk.net;
	spf=none smtp.mailfrom=mowerk.net;
	arc=none smtp.remote-ip=92.204.71.196
Received: from sxb1nlsmtp02-03.prod.sxb1.secureserver.net (sxb1nlsmtp02-03.prod.sxb1.secureserver.net [92.204.71.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EC3606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1EC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mowerk.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mowerk.net
Received: from 64.189.205.92.host.secureserver.net ([92.205.189.64])
	by : HOSTING RELAY : with ESMTPS
	id dRkIxc3ihdQjGdRkJxYlmW; Tue, 15 Dec 2026 12:35:07 +0000
X-SECURESERVER-ACCT: 92.205.189.64
X-CMAE-Analysis: v=2.4 cv=UY3E26SN c=1 sm=1 tr=0 ts=6b2133fb
 a=CBZFPsu8XN3xZqRUUnmjPA==:117 a=CBZFPsu8XN3xZqRUUnmjPA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=hmkcLg2-ik4A:10
 a=VwQbUJbxAAAA:8 a=-38Avk4fAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=-U3b7nvNy9ar18kMRFwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=qEJGOrSQMkVTVZfT2C9t:22
Received: from mo-e15-eos.fritz.box (p54b43e1f.dip0.t-ipconnect.de [84.180.62.31])
	by 64.189.205.92.host.secureserver.net (Postfix) with ESMTPSA id 24031941;
	Tue, 15 Dec 2026 12:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mowerk.net;
	s=default; t=1797338106;
	bh=O0oNFRyWQhuiIeWJJMl0DN5coa5AzTyZc0RCYZn14hg=; h=From:To:Subject;
	b=ccQ4ZG5Kgl0S3nTC8Khb1TtciT22RDejqfJIaOxnFmHAWLp/H4XLtIXLHGdEOlFUL
	 56xeSotEErvffPyaMsB2fPGL8+jT8RVelnJyeOr90tTt1RoS5FAIEqhWI0crSrh/eH
	 aa2lzClV9CR7PHc443YceOq4FJkC1WRlzYX4zmayFIesiIxNeXWRYi9YDqMfiwmPCH
	 YlPTOUXa0Tea27oAYSBfWcmvRG2giWh42yd49rjR++9skGf6kPz+EyhAiYItQa/sMz
	 AZEHB9GD5s6E7eHcfwi/fVnalUZJ/tbmvsSR/Je2N48RlSQYxsynh+YfEk4ZTEzNBg
	 MEn1d+hw/n5eg==
Authentication-Results: 64.189.205.92.host.secureserver.net;
	spf=pass (sender IP is 84.180.62.31) smtp.mailfrom=mo@mowerk.net smtp.helo=mo-e15-eos.fritz.box
Received-SPF: pass (64.189.205.92.host.secureserver.net: connection is authenticated)
From: =?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
	Majid Hajiheidari <majidhhdri@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v3] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event
Date: Tue, 15 Dec 2026 13:34:44 +0100
Message-ID: <20261215123444.2595003-1-mo@mowerk.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfOG4cO/JqyQy0X4WX2Dx4GBHAlfGDy5TliKsL1HFFcXd4uRaYScCu1lXJsfGTWI0My5mJFMyW7H2HwbyL88ENX7ZEOPrNKPuggPwWa5GPLAESUWuSJUb
 cVZRcB6Z2EQ/KuWaKdJxtHMaSCkCZ1azFpN+yyfsHQ6IsCAMgeApCStP3KAMrb/v2QC2NZSInyUB1peH/BVpMnURMRSajkDFC8x6SL1JrbzASxau0DuGfpe9
 RcU8fR/QOMh73Z/ZI8kRKXhwpWTZH3GVAQAACe9/rVcCa8sST3P7ZLecr/8V9c9Sy69Fm0pIysGmp/acRlj8nx3tVxgoQd5olvRzz5QFOSOJNeBpz8Wd59Vd
 aj0aRltWkH1Bpu+7kC2IxHZBwUyX4FiHzky/dFMOqQx4rE3Cedxn0ZLW8qp0IArV0d5+7vRrdJXbl/YvzNldC1hTxNLxO/slhgnqo7sineS2dYDsN7kEvnWw
 /BFKzQTIrvqbSMRhiCsZONVbelfCuoX4tfSNXYSsnK+kygAIgRQuLz+LDvrLXrwdafOA4TI9U71cas7h

The WCN3950 sends the vendor event for the baudrate change late, and it
is taken as the answer to the last firmware segment:

  Bluetooth: hci0: QCA TLV response size mismatch

Drop it in qca_recv_event() and wait for it in qca_set_speed() on the
WCN3950, as already done for WCN3990, WCN6750, WCN6855 and WCN7850.

Fixes: d5712c511cb3 ("Bluetooth: qca: add WCN3950 support")
Tested-by: Majid Hajiheidari <majidhhdri@gmail.com> # sm6125-xiaomi-laurel-sprout
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Timo Könnecke <mo@mowerk.net>
---

Notes:
    Changes in v3:
    - Drop the sentence about the AI coding assistant from the commit
      message (Bart), it is kept here.
    - Add Bart's Reviewed-by.
    - Link to v2: https://lore.kernel.org/all/20261214170334.2009473-1-mo@mowerk.net/
    
    Changes in v2:
    - Add the missing "---" separator; in v1 the notes below it ended up in
      the commit message.
    - Shorter commit message, the tool use as one sentence instead of the
      disclosure lines.
    - Add Majid's Tested-by.
    - Link to v1: https://lore.kernel.org/all/20261212220803.571116-1-mo@mowerk.net/
    
    The problem was found and the fix written with an AI coding assistant
    (Claude).
    
    Tested on a F(x)tec Pro1-X (SM6115, WCN3950), 7.4-rc5 based: 20 of 20
    Bluetooth power-ons, each with a firmware download at 3.2 Mbaud, no
    baudrate timeout and no failed download. The tests were run by the
    assistant on my device; I read the change and the results back.
    Compile-tested on bluetooth-next.
    
    Shuai Zhang posted the same change for the WCN3988, the two patches
    touch neighbouring lines:
    https://lore.kernel.org/all/20261104095026.3414666-1-shuai.zhang@oss.qualcomm.com/

 drivers/bluetooth/hci_qca.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index f695fe3c70e7..7b4a5ac4f473 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1531,6 +1531,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		}
 
 		switch (soc_type) {
+		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
 		case QCA_WCN6855:
@@ -1570,6 +1571,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		}
 
 		switch (soc_type) {
+		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
 		case QCA_WCN6855:

base-commit: 9e5794dc5cbaf0469998cc094aa6c567e73c7484
-- 
2.56.1

