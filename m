Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005973;
	b=w2Bg7ifhWNizlBwDdkNhyDu5RmnAsTShe4Rz6sdOv8YvIOa1jxYTSe0l4PvqN/MO5AZn
	 4s1RGJjqUQm1c2zcVm5YEbLi/xXwfhZGPTusq+UOzL40ttRky5j8n7gyHRjbsUAiWJ1Ef
	 frlNxHj27VDpE/9cGrEzNugDHv82t+MrWHsjYMexKZPsUajEgddOQFcJ+kXsyiCHz0jWW
	 P+mhYhVNaYmEnHhx3PI7KtinMtk2nHkK2ZYiHil0BjjxB11/QQeDRElipcXT9DCgPdXDU
	 pOtqpMAwpSR9HRRGZcFrsoyFZIEII8k9E+zlsS5ozZfEhTsDWgkFcK9jHs/krpbhqHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
	b=NLgVrlDygZryDSUaSvBtGr7PdrD2zv4htAX5IsotQOfulSNaNDk496QzFBwhVTUtEd6m
	 42zYj6dV/4a2QOZN6/rXQILBl0ueAushgsNs9mFiLoE88KytDzwPN0ltKkt4m09RFK22W
	 34OicQZAeUsU/Q2rBDWOtqTANya6Ce06wbsMYBLuc4s8rNMjvkyreL8lvnGqAvjCfu6HB
	 Ig1/3GNVvPJ7/ttXCOTMzoBBNX54cF/XkAYkRAltQ7PphX3jCf6x4qmlTEglNPGwsFaYX
	 nmfeivxrKL7nMptWYJQ6ktdUKgglRppA/C7liW+0cOPcTvLS+meoGP5gZHYaGi/NsKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D9roaGg/";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827BD606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827BD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9roaGg/
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so609076f8f.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005972; x=1797610772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
        b=D9roaGg/sPxqsPYImcsQhtguU8+/2PWJPxK3rr0FZSJjsIqhWs7RjSRaSaskurc0c3
         Kd6z/h1bq+NkHamdRTETmZvOrFeYiCilwAazpf1mWxwlYZiZneZmxNirnRI+hhdK3c2+
         TTiKe0MDTp2p9WviB7+UDfvL18JoiJzS/s39HPPZrbTtO4I7zlhX3Nw8BNxSf98GFt/l
         D4hEyad4qGWVb6wAZ+Lxjj2kuMPKlgbilKLqW4wYlLARJWH7sA5D/bd3YmPnW4pTa27u
         hG2kmLd7+K7tq22vFJkknZ1bU/mhN8IXfrrxZB/1ok7Tt19kswXGZo1FFunOW7rZj5pZ
         FrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005972; x=1797610772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
        b=Q+mrsfvYyDnSkUwf6ek5vcdnSp1vvQQdI1BrhLdtEsRi8/rOUYNMXQ0YJCnZpCUBoD
         ar2O2sty/UAFm69mQD3SenqN1n21d6Ud63S/c0y92Vo+haYQNC+lorAsj1+st5oHTAp4
         aCWbPKwSbiY2yOdBWkVohX3e+4oDZpBY4AE553ldAUNRyGz7tVpKsXNmBddW/ssjb7zk
         oEJte9TpCCRoP6CB4pDX3z9a6511VhpQxx1tw/K6Ber2EsKGrdvl3O+g848oI4klYgKd
         oTC2tu2VDacfGJmnJVY2QIAmV5ZC6Tuw85ZXC0NpCfT0iPCtFhQGkc5C07wBIzqYFuKv
         UWAQ==
X-Forwarded-Encrypted: i=1; AL+hErHtXs5YimyYQP2xNG5+07TZSdyxDarwT1Jdk0AWY24dU7629b9taFaaKM6JXpS6iX7pXMGvsc2c19atK+73@vger.kernel.org
X-Gm-Message-State: APuU4Z8DkwDyrDlWr9PUtuXCmfwjINCeMM3lga5sxqW5gROysnOjsmME
	LtZ5+Vnp0y7kkn0WkVN4RFro96dc7L4WjgyVUc0VR+39+Ddwamujmfi+
X-Gm-Gg: AZFdTZcqMwIoidjMRNnZoA/h2nM2lerYFu1tFYiy5RulWPhaipjBOPHI7RuteDxqehs
	lp6sBM4kXXd4Z391zeR2Ncr9meiQRxUsYGnJtfl67rmzAqwTFeI/qYNFdbxuzMuBDr/XZj6gpoQ
	CKUNe1Xfm2qqXCRO8t0qB1wIoM+z6zsk/GURMk6JR6cmigHew4kQlKupOR0NwF5GzVekslg9ZlI
	+Z/HMVQAypC2cOEIFvIbqVZbriY23bdyfpwRSePtxd7KKYpVofTlX10zo7qqORC26VkLTRjZLwA
	sGQYFwyrn+gFDqZu61Nptv27EPabsRPK376klHe2hW+2xZZlREd07AyuqFiTHWuKpNLEWk2vudp
	lOI5gl5lNt4Ax8BTy51yAliQryJtVo2QXYAGQlGdNj32anaC/h6OHmRt8yPl+s/p4B/38nGg1Ax
	wrH3XbjkzDyMZwPsttQP68vPraBScnUD0hOhpjMt/1I/v/r/+1W/WiyLNVT2YU99mtmqTjkJKo5
	YovX5R+NPf1fM6dzN+T6Wj7lwJ9yDUUl2lganpeonjzhxaW6IXh5d5PFqLtc5cfNEZbtNB7wooJ
	jbwLmdeBGJTFUm3oV3pANsILkhYLsVT07oN1FBfCEkz8LJsjt6e6vwYgSKVftH3jEkaUKUzeRg=
	=
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr61709395e9.29.1797005971855;
        Fri, 11 Dec 2026 08:19:31 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm83398405e9.3.2026.12.11.08.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:19:31 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 6/7] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Fri, 11 Dec 2026 18:16:07 +0200
Message-ID: <20261211161608.1773-7-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. User space can change it through
power/wakeup.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which now runs only after the system has resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 74b7babe5d73..3205e5d53c10 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/usb/typec_mux.h>
@@ -472,6 +473,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	/* pmic_glink reports the notifications as wakeup events */
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
-- 
2.43.0

