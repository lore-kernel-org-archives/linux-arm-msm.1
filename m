Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532471;
	b=FfON2OqDFBWu9FjgU4XjuXAISMTVPB6/G4smkZhmPSQ5kiNJu/pPYkIqhG46Pfz2b3cP
	 OfjDWZ98ge5CAtyE3rZ+h/HpB+phuugk3iczFhgH3UuKUka/JPYxgchw3KMks1CUAUoTf
	 74f0chjUq+BSGMTxXyzVhu8wLxTB+ihc1Qot0qqsufZK5pIL8ZocjsCRgXRildmKqEeza
	 6FsWgzvFzZM+qH/anWVKInPCnJ9LAzoCI67Z1cSoaDMe7SaED3wPu29ffXHhwXMUiBpDn
	 9eOkI+G7DrHVi7Nn1w0SgP4m+Vusu02YWkEghV0AUCXqfYvACVyB2chV9rWA0oJWy+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 From:To:Cc:Subject:In-Reply-To:References;
	bh=XXLmuB7nePx8luXL09/IXmm8ztOYl3HOVoxX/bX6ZgY=;
	b=4921ebNZIC/hcdu6MGSASjfWUSYYNfPLeID0AOWolOTckVe+2s5iSPv5A9IeTRhfaYbh
	 OEmq4uPt0t+8sZ8ml3Mq7KF5LZPrDRfcauGly7xzxjSa+o0ojLwlP+R0ze3Y6bOuxYMdP
	 Z0HWKVYnYq+t0o5wqfZIzJcjM4VuioRt7ojeVbD9ZShzzeMWkhIY71psbJrgqn1eVNuht
	 gritAyvu3qPzscTfXA/LQKiAenTd60wzHkM39haoHeF9nrfeCa/ot2HqJoOLUW47ZjFo9
	 hwIX/0zdZv6xw8pjHDhaA1OHf5Svr+F4oNjeK0K0bWqxQypqDJIiXxRn5QoGCknEgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lBhbLeg/";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEF7606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEF7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBhbLeg/
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso596842a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532470; x=1798137270; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXLmuB7nePx8luXL09/IXmm8ztOYl3HOVoxX/bX6ZgY=;
        b=lBhbLeg/Cr4AMDgNDfiiL2Y464lU1QRiz3nUFiPrHOVKohtIYfyZrOCBW7pJQFxk7K
         IuzoRi5v9G3PwrlMutXRJCEXTMiUdkHZC/5En3a56XNahXqeYPJl8OX+2R/hFvh0G6cw
         sbx+EirQ54p039CPRlz2Uo8yaQoQ2FAoHZlL1EFb5dts3dVs4VxuqED4T0e4hEA9SgVR
         0/GBZw4B/26aUzAtAwCPrMHSTJon7llrWY+RlM1MIl3tv7cJBeIx81smQCP5meLKP9aY
         fP0YlVh+GntSL4hCFlMn7qSZs/5rU6RonCAHn5bc6I/3px+2PGRVq3mNXfgelaNNTYi2
         b7cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532470; x=1798137270;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XXLmuB7nePx8luXL09/IXmm8ztOYl3HOVoxX/bX6ZgY=;
        b=ayGsHAqe7ZECSwz/RV/F7nPj1pet2R2HSJb+tnVHvgqQb0k7VDU0jfOtBxUrCKZhtL
         cQ16Cjr+zSj2toyOvL0G9DLHKzHgMAmaJ10jzhFLbPuhajjXqG0Tk/e0/Q7S4vjlGHEa
         egDbT+ZXsQxeV9YLZLz0b51X4ABtDg3t43W7yTx5Kt0D1RihPjbyYlwqTkAtu3+ZUpGL
         Hr/lDR0oUhC5ss73z3qTybfsnSokAGEeBLdraQulSn51Jt5vnCoAIPi5uHny8FzOiqFV
         mpjwCAAcoavRu+hTCwT6T9ux3581B9ark/fvT4o5PGvSfRnm34ttUjG3h/e9OHmkezYF
         kadg==
X-Forwarded-Encrypted: i=1; AL+hErGtkHeSJYeIKN2639m3W0MafHHUvJAxgYMqqKwL6Dr6FgXDAaNPXCo/vWUDVCr5vnvXbh13k5/vTRJ8UGKX@vger.kernel.org
X-Gm-Message-State: AB4q+uFgkRfg0iAJsjLBAkPyAi4qZsTk/DhTLlXHJV2Cv4sjVVd+t42c
	t/a2737saUN6JmchWDNsFBHwkZ8pcUjPlKmjnQHxEpapXW5o2/NHILfW
X-Gm-Gg: AZFdTZdoqpVaZf3gihskB2b+kMgFp3+Y7I71MTRc5Cb740UB1RaDzr1mawj+ZIszFvS
	/WsCJ50wtVC4h0M+BN4lV4P4tCDTUnG2Zhuk/gFqCha/LHSOCMfNSMY/mHQ/IwvijWYXXfRHlGI
	oKh/w6qXKDuUNs+4H5Z+Yf25/lMOX6cZ10YdsKLpd84/wVJ/Hx7dqY0YNlTT1vPLvN2+XsTJ0Fs
	o5fJ2RE9HX27eI/rDE4tfYNktFB/D+1TAdVSoVSfYaCJnOvlSbzpgLMKhB1DkkPfpgX9YcG/5Eq
	W0Qgg+avl6BUZtohR3wePC3bQbsEyrpHcs2//QDBumJqoID5yZ4XMB7sB7ulsd9AuyDWOiJMUbG
	X0yHjN1XkKfV0JP6w6l/avwhWD3IAXrPoA90wWDRvDn+b9ulosVllinLe0AfD9c86H3tTzzfu0i
	D1MdP4B+HvLFsIBRYfat+Xmj6UAIvUoEspHMJ4ghhddBVwRkfzZwflSXQG6zpZ/r/tb4HUku0jQ
	VeGjOcFDa4oU7wofQ8pO5lNKOHnGOdwGg1bqYsbzHJ2fBq85KNvA3M7Ta6aRDhBdWs/3arEblzP
	kLkyNzVstpm82ciYmB37R8JDApoaWgnbOwRyr7fuw2n0gtiKbHf5gCfzgqIMV77AmcCungAKrPv
	y5l6QyvU/
X-Received: by 2002:a17:90b:264e:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b9702a2162mr2180224a91.48.1797532470060;
        Thu, 17 Dec 2026 10:34:30 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm18276893a91.0.2026.12.17.10.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:34:29 -0800 (PST)
Date: Thu, 17 Dec 2026 23:34:16 +0500
Message-ID: <179753245627.66258.7390731142033341851@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
In-Reply-To: <f6a287f5-a924-4051-bf74-275dc1ed97f7@linaro.org>
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
 <f6a287f5-a924-4051-bf74-275dc1ed97f7@linaro.org>

> In fact logically the debounce_cc flag and the workqueue should be
> unnecessary.

I dropped both and kept the get_cc() checks from v2. With no charger
connected, the Xiaomi Pad 6 powered the hub at boot and on two
replugs, one in each orientation.

When I unplugged a charger from the tablet, CC_ATTACHED was still
set. Both TYPEC_DEBOUNCE_DONE and TYPEC_ATTACH_DETACH_STATE were
clear, so get_cc() reported both pins open and TCPM detached.
I didn't hit the -EBUSY path.

I also saw an intermittent data role mismatch when plugging the charger
into the hub. I reproduced it twice in four attempts with the old timer
in place.
