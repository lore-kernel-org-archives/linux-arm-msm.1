Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114329;
	b=Zz8sJmaogMtDOSsyTBXDq1Awms2q3+3tO6/dJo25PsyM8V4+GknB0ph9J0KqciWGm6cM
	 PQWpMG1b9cfQWBwnapn4mInwc0cls30KijRVK2X9fX2jUgaWbi/lhkoad4O0Rfog1SJRe
	 RBsMZlJkH7fmcrG6eU9v90/50GAfLt7k5b1xnA+ZwoFFLD5FJrhCsPESvBGh16HI5gxmX
	 YuGhHaYk6o8/Q6mOnpc9fti+Osph7iQ8Q2VBiFLAOsHeobQ7IGnLbND38CPii2RHbn7Lp
	 u/KtPKPKN/7hVz6pVeeF85pcGzdpgfStoWQHHxSoq60zagFoZh5G45OhyDRgbdzSuCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zXWsWgYFQ6B0wJb3b60SZQNO606Nwm5J3szMiQvs6NA=;
	b=wKEh2hIXx0dQQ/zbJwZDJvXDFsabxwq9sD2AOcb5giWtS8FAzC6HHUMA22X4SlDkzpI3
	 OdyD4JwWGykndRtK7vyj0PYJA05igtv9MQTzCeOdsxVB/ncfIH+chNIB1W3JwQoe/dR+Q
	 QpHMvYuIvy/OjCO4TBpX7oEJCBErZ1tcZaTsdieVG9z8G2wZRvoltAfmmb36MGw01cqHl
	 lF1HSxlfoV/otFJRRnivZWDgmKgVFHTkJRhrLy15abgi6jQoK60ZRblh4eb0uMG9jeggc
	 CCM2A8NRCrt/B9LGPXkJlWIjUbYKSQs8s0VoSuNCcjhz9jHDQplrncl0kKVmREQMVrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lflXN1CT;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B172606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 22:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B172606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lflXN1CT
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f47a869962so8487825ad.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114329; x=1797719129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXWsWgYFQ6B0wJb3b60SZQNO606Nwm5J3szMiQvs6NA=;
        b=lflXN1CTQUYQC46h5qUSllWPIarxvQydH3HSP0R3zUyNFV1h3Oynr7mX9VGCNIj8JU
         6nt01IhcblsV7rWZflhvz+8KlN3JTTBYz13JO2Qtz9pL/Ll+SJqdr+pTNYJ0ke+7Z4au
         YWBQyYGd8AXk9HiX+Slbr1bAw8AWtCFBTF7vBeDDfUoEfd05Cd1EuRUxwdPue2A4Q4uR
         u9scgixI6cK1iZnop1L8eYFia/9eeTUqDb0W8BwAagCzGinK5Pm+HSfyadRhnqNKSNBP
         DCwbQDnQOSXpgGSOSBRsjZl1QWwnMUSsCH5VC9ZRK8DCbAPcAnhUEp4XMiO65dLdTAx+
         a56g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114329; x=1797719129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zXWsWgYFQ6B0wJb3b60SZQNO606Nwm5J3szMiQvs6NA=;
        b=zDNyVyFRoqYLbqufj/iQARLj7g63T+ahJR/H0ObG/K9RNVgAOSNjx3mqQfncQrPYEm
         sT9+kJSDJStOCCK2AywvLwy2nwlXa2/osNQ3new5GQjRVmpcbFfiAjknEAxDiJAlNnHC
         HPDBKJi9dQ6i3lx2Uqr54UEEUSHJehq4fajFgVb1e5KtqGWM3PPAWYafw7Y58luKswQD
         KYetLKmGVioOrOFz/p4SN9m3E5WkfuTKeGtRy2U0/P2jqH6PlqPzS8yk5+G3KhjNkvKb
         Ax/nxHE/K6aEnMoHBuGv3VOJS/VlOmBJNOh8n3+kvMvtGRzkat6aX0sjhrpBW/V5qvQv
         YrMQ==
X-Forwarded-Encrypted: i=1; AL+hErE9FIsIAlRxJy7X/VjabEj+M9fZPU+7seO6qiVtZaEHXOA86WZfeRUUA3kQbxfno+vIBzto+CFD/fmC+X8x@vger.kernel.org
X-Gm-Message-State: AB4q+uHnKrP3D+gLUAbf5aLJJ3d5VnOK0kt08pUtQPeHBOjDOxlESPv4
	Hy0wXVwLmaJmVlkEVVpdZeFyqDMOl+BZwXnos6Ryka2vIJHiKiFp7o0=
X-Gm-Gg: AZFdTZfVjm9rV5jAQaN6msDlGKxiRmKZcUYNi1GEsn4odIjeEwRJrZwTRPnydYv/EQ8
	a40aGOQtcMzfZ73qkjlQgLj587SDWiD76lLNhlYpvrjIaw7/E/e04PIJMcVkCeswuXBBrOMzZWg
	VL9BT9BUy1Aq7SPaZmNQuxuGk6cVwuzzsHyag+AueYupN25cQTzBOJOZUlrCeRqm0qNMU6LnkBP
	mUaQHrb3eiKbIW2b/0wjdz2tlHV9pmZjbUNUYZABvamhF5WIaLisOb7JawI4Fe7/0n24Cbrv71E
	inAkdGtXBL6RYK6Gyqd+j3ei7jk0v955abtXStSUgTqcGxyz++RBDx4iqo09yRTS3/u+Vypkrvq
	YIQnA6M1J5xeJpYoxcHPNUjv1fCXKFNLAPiJplDd92xF5aJfB+FLmRFzNk1uKl+3kofwcvfqij5
	eNeJtphofII85ULex+fhet8Zc6gbi54NFmR//tuyvtuc3MUwjU2xs7pcZhv/mrARRDzWNKjDXZb
	rFPVDDHtZnd0Xip6KfO1VDbNx7iJyiBG7tibCiFQ8oFFouohJeBY0ZkTIMbw59mkcehNp2q22cv
	yPXNpTA0Z8SsG+5++n8nsy4uNvjMrzdI6N09jAZ3kZM4S7CSL5HA6O19p23UjUsfXJqqRR4dymJ
	cLKMUz+x6iJcOOg==
X-Received: by 2002:a17:90b:570d:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b8e9fd891emr1181360a91.35.1797114328923;
        Sat, 12 Dec 2026 14:25:28 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm9684802a91.9.2026.12.12.14.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:25:27 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: 26rote@gmail.com
Cc: vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	val@packett.cool,
	wesley.cheng@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] phy: qcom: qmp-combo: Leave the USB PCS alone in DP-only mode
Date: Sat, 12 Dec 2026 14:25:22 -0800
Message-ID: <20261212222522.1140055-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261103135051.1668-1-26rote@gmail.com>
References: <20261103135051.1668-1-26rote@gmail.com>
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

On Tue, Nov 03, 2026 at 10:50:51PM +0900, Joonhoe Kim wrote:
> On a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with a USB-C monitor
> in pin assignment C, resume from s2idle fails with "phy initialization
> timed-out", the dwc3 resume returns -110 and USB stops working.

I see the same failure on an ASUS Zenbook A16 (UX3607OA, Glymur), and
this patch fixes it. Here the monitor was already unplugged before the
suspend: the mux switch is skipped while the DP PHY is still powered on
("DP PHY is still in use, delaying switch") and nothing retries it, so
the empty port goes into s2idle in DP-only mode.

Test: plug in a 4-lane DP-only monitor, unplug it, s2idle with the port
empty, resume, plug in a USB 3 card reader.

  without the patch: USB on that port dead after resume, 2 of 2
  with the patch:    reader at 5 Gb/s after resume, 3 of 3 (one boot)

With the patch there was no PHY timeout in any of these cycles, neither
on resume nor when the reader was plugged into the port still in DP-only
mode.

This was on v7.4-rc5 with out-of-tree Glymur patches, including others
to this driver and Krishna Kurapati's "usb: dwc3: qcom: Add support to
skip phy management by USB core", with USB wakeup disabled on the
controllers. So dwc3 really exits and re-inits the PHY over s2idle here.

One of the four monitor plugs with the patch left the monitor dark after
link training had succeeded. Replugging it helped. I don't know the
cause and have nothing that points to this patch.

Suspend with the monitor still connected was not tested.

Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)

AI coding assistants helped run these tests and draft this reply; the
results are from the hardware runs.

Thanks,
Burke
