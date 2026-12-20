Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747411;
	b=CS7zAewk5xnxTaUdY/N43A21FEzKeUjbsASHjp6WOL6RbKve21Ezxv8sNglZlGmN3tTO
	 1oAZ298fziNcYlP3fRu0cU6aIDVcBZybMrp+9N3l+yz1j0BxPlRzBLlaML44tnVdXh3Qx
	 jZ0uW69BEwn2EtxT/mZ0yERVBGu303OyDQk/sDCr7mXvRsEGLREoTS0VNXADjpOi42u3r
	 pCAoz6Vd+tFNHZkWR5tKeJrvgC9/g9C+T6t/NaOS/qKyu/ouMUW2qkUZA/7sQGSjoLrk7
	 yVppZCfUpcibeyKZFn88P1jptqMkR0sStQp4YqjC68UfBIrvBp0v3u4Adn5dpnfDAWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/K8xHnPqXx4eOWEzqkevFhuofyQBg+Htx3yimg0CyKU=;
	b=Gw4B7215jGVqWVkqZAi4O+TR0A24tU+YjpNJPxUFDrNVdXHsDS342XuL71G4t0ffx3uU
	 VMKXOPVsk2wG+fKxKFRYorsdHtwW+/zI8CR+MaV/j92yx/fkex+QK7++wCv9rvOJE0C31
	 12tifJPpaSuB2LN/3AgC67Ni83g86VWzYn3X0okYF1YXc2DZH8/fXJbPbke9MCvwMliD6
	 JiRoz3jJecRfCrKIexn2N8sYyt6HvyX/J4xb6n+/4/JcFXqqv1fYI6KrQNnAedIue1M0+
	 nvAOu6mqs3KkX2WrAysKGCP6CTG7nLxtltrBI+a8HZK7FGscOwkxs/tsquKU0Ijeugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPPxFT6q;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A60606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 06:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A60606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPPxFT6q
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso1790967e87.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 22:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797747409; x=1798352209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/K8xHnPqXx4eOWEzqkevFhuofyQBg+Htx3yimg0CyKU=;
        b=VPPxFT6qmV4uTK5wi9mol4iFcCE8/WK6Jut9DHq5fPl9HlaqHjK5VOBCpufa6dSiIH
         9+gFliiTp4FeyQziwIyUSbHnj/Zlax5qnLSRMfDOuP0Giegve7NgbILoyG6yK7PBAZaZ
         WuNa9OSd0A0VIabpPhHBN1MhmP3h2MkFmUejfG9g02aSQZeafufhcS9PfDtpUsvULWnk
         xzdacqnbtSY91/VNqT7w+ak6e9HfqTUBJkUtteFaV/oztMLQ4LUWSY2vk1NzuetYqy57
         NILHAa5x1OflFIzeRTbuJt9OFpNKVcC6rtzYGoaSwlEV3SYNiiT4IsBo2yF+KQJViS/T
         DhKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797747409; x=1798352209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/K8xHnPqXx4eOWEzqkevFhuofyQBg+Htx3yimg0CyKU=;
        b=mO1ML8QDmih/tn+9opEe2hhYdo7DYwTciF/gi5B+qKV8oMQdKXoPEKFCa4XmNWjTvQ
         GhvObJpEImi/MXw7YZ9aQdRDtcuz4Nnyf1H2weBT52eKOMW9OjCSjroYHle5/Jpcw67Q
         SbdzFUumYQh3lOG9zL+cyoiY8nxBDF7lkjDdy9E/7xPjwdEMh1zqRs5UOpekXx4FgFnv
         1HISNFjg2u8IA+aBqJw6tS1Gq6i7Xu5wxnML2nbXW3re++HF4RXE5bHn4lJYFltxV236
         avSt51RbSA5wwSL41yVk76oLB8+CwH3R1cSbcACXodoEDK3FWhjpDzb2IKWBeNeynrtJ
         YaRA==
X-Forwarded-Encrypted: i=1; AL+hErGacQWURHJQeYYzqk5ZAAePpJDxuZBQv6Pekgn/Xw8n+vn95pZvV7g6JhjfxNSjx3i3FlGO0uAdkeYVvGpB@vger.kernel.org
X-Gm-Message-State: AB4q+uFNIaMzG5JlaARTa2lkm5BIf57RuCXduUyEpdtNsCofEdIoE/9+
	7mBAesyk3h46Xm+jtjxkbH+HZ7/OmI99zK22XqD0kLj+K9OJYQp7KWDr
X-Gm-Gg: AZFdTZcc6Q0ggYUnmd6kfAxpAbLWZh7cKoejTFD0VBIYomOlrYrZ/mtB+n6WKV2lr3L
	bJ6ts0UZYJrMEh8nAbtvLAP3XuhEen1pQDdmTpV8Mw5pdRVAJ4KqCvSaYTILEMOYXiS+QlFBmCu
	+3j3rnigIgrbhpR6uShbdKdinbuUFVoFwhy2Fnje+09ATj17eZgXmKw9WN5kd3RB6I05reU7m1b
	6lwOyuxvzDLzCmiIXbNeG7YEls6HRJZceJhEUWomPPhZU6nMvxC2C6CLzX7wh5BhGAXaUb6ClOF
	ekjODvP94/WdtDfU1hFqHKvkZqHgwYKIgCMqc4E1eYSiZKwjPDURjs0eZbGHzyFFOYZgO/M6vDG
	lLHN0Ikcu14oM73D+276KdKsMcuUMuGqsd0jkVyCRoVBZN5y/q8dZOLRYP2HmV9mpBaaPnaPAnG
	XJymlX7H/YvG5/eQxqIgBU4MEfc5jJ5d6hvOLRzXnSraY8SAe6GLA3DNyS2qW854NctdT3DyfmJ
	XCJXrMg2JsHU7QyYNj/cGXq76K7kSelCA3TqFLM6d+BUJ43Vhj/tXGnQ7XqjIrOWpUJHoWaSSDK
	rNnnMp79JHEHw8LPpq0o7HWVdIGLJ/0PR2OTFyfhDbO1w+Tsm4CP63cuIxpVQ9a1o/xLfmI+SXS
	RMUBRWQ==
X-Received: by 2002:a05:6512:3f23:b0:5c5:6a76:527a with SMTP id 2adb3069b0e04-5c57982ab01mr732884e87.34.1797747408421;
        Sat, 19 Dec 2026 22:16:48 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8bf4sm723014e87.20.2026.12.19.22.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:16:47 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Sun, 20 Dec 2026 11:16:43 +0500
Message-ID: <20261220061643.87281-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <3cefe543-a9f6-4d4a-ba50-dd2ae1cd5c32@linaro.org>
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com> <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org> <179757083785.32226.793999971765487776@gmail.com> <3cefe543-a9f6-4d4a-ba50-dd2ae1cd5c32@linaro.org>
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

> Don't you rely on the delayed work in that series ?

Yes, in v4 4/4 I added cc_pending so the existing delayed work
could report CC changes that arrived during the 2 ms debounce
window. Once I removed cc_debounce_dwork and debouncing_cc, I
could drop cc_pending and call tcpm_cc_change() and
tcpm_vbus_change() directly from qcom_pmic_typec_port_resume().

I could wake my Xiaomi Pad 6 by plugging in the charger or
unplugging it. With cable wakeup disabled, the tablet sent a Hard
Reset after resume and renegotiated 9 V at 2 A after an 810 ms
drop in VBUS.

For v3, I'd have get_cc() check TYPEC_DEBOUNCE_DONE and the
attach bit in register 0x1509 (1/2), then remove the delayed work
(2/2). Would you be OK with me sending v3 first and rebasing the
Hard Reset and wakeup series (v5) on top?
