Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545685;
	b=3iJZ+vmNIqFTIgh2DyUEesKxzctvRxN4QLHzVgo4eUdB/LNDs4OHfS15ZuaHJJSdjHGw
	 HoKa8kqh8fx7mhthVXljMiaKKh5HQT4qaoQ67rJvWoennw1bWH1w5pYRSkOnr9FuB8hn8
	 UmKYegzkeMsKwrW1qM2REvs52ZUIQYHR37K9XhyBZ8NqyiWP3cn+OIKbmXqmWdUnYWAVr
	 nOSa4LUwDyPr7pdcKwpqkI91R1aeeMAfCNdP7R5oN9u4PNZ4GYrakGk4usSr4QVsstDvO
	 qKsAZPxEfQXdb9rg3trKU9te5iCwDWHvVnFXw0Ia2YmlF+CB8S6WWKzPuXX59SGxpzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gj6FO7zTGcJAh4UbSQHkhXh+oHEjbifuzcmMEh74mfg=;
	b=kIpLHNTSOs9yPVGVmwaanJd+CvOAyeYKWBCD8p40KGUj6GO4fpYWRFsqty2xBpzK1C6U
	 CjhlP1qCryf6u1KdmCUB6EM7SpP4FAvDCAAm4lxbr+H6rX6p2jrozI5tp8F5hq+X7ehxw
	 LgrdM2g+uqaobEwqbC3gLtlyi+X0IQgWcJI0AqpfJ+6qJcJU25ZknucFiTTtAMVZ/cx5a
	 whq6AzwtCpVbEK8fV+mhdExNZ7AQvZvOi/V62mLozdTC2vDQ9B8Egw+ZDWdQygVzjS3Ly
	 KZqsjKsSy1cv3cjncFxknlrTtAaaPfZ/YejzQCxR5uf4XtzVilKg2pRz+jGTETNtk6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAA2uWmg;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD1A606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAA2uWmg
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso12477291fa.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545683; x=1798150483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gj6FO7zTGcJAh4UbSQHkhXh+oHEjbifuzcmMEh74mfg=;
        b=cAA2uWmgQX1XGCVcJS1Vx5ret4mH+MxOmk9d6fjX05FwJExpHKYrbOlwltj12QP9vF
         y6WsvInrXc5GXf8IYP80idOyuzZn6ZwQMe2W5BQbV2Kz+NfSLltPINXKbbdH1dU3FOd7
         hvpJXWIgPkrLwSB0DxaC4ZXz1HBdqip9xW0Ns+Ch3sJ+EF6JCfaS4k+9GvinmZsEJrsc
         RwMNg36GypNy80UKxO3q7ScYAEpqFnj5cUl7/VNBMsqpGE6MXo4eUCD4xgW2M06/sOqu
         OQ0VeUV5DxVd1GnIWA6VtF/mdi8VvUXD/t2bVfJ7inmGiKIZUNoicH+z0REJJSZJTyBJ
         Uvtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545683; x=1798150483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gj6FO7zTGcJAh4UbSQHkhXh+oHEjbifuzcmMEh74mfg=;
        b=Mjf73/Dj6QMT7y3COAcBejnOAs/hG901gdGjSBMn87dFmT9zJqk8t9cUJowZJopKrX
         FbhsJBZJ3ewx5Wq4+U8gBp4lnVKgzcSlho2RbEgFgnT/slDrnpaQtN4/eRC77+WqJDkq
         GY3JboPG34vIy/kd57Zxh6dp52Y6iZadSuxxPWWMw+BJNF2z94y75LBm7PO2UDIOhzFe
         hiS/mC82g971s0K/MFQ+SD8jsks6/dL7qr74vT0+19GHbYoF1r3/emD0SnN4Cl8X6Fz0
         ibYRKEz02DjgsTxKxoDHb18xlPM390wIeoST2qzPsSxRrEx/rgAYsPTjBSHElebgZx/H
         tf4A==
X-Forwarded-Encrypted: i=1; AL+hErFJsWjFKhkScfErWCJ9nTtCHaae02yQjeZaugQN0jE5JnKB8Oc+BObW+xiQrze6std6ZjQQ1mqUuK1GiDbS@vger.kernel.org
X-Gm-Message-State: AB4q+uH4u0wZylMp1B6Rc9lrIJ4I7IGY8jRHVV/CX2ZixOibJzKdffjo
	FVici19LCExmvSq/nBBwIh7V24LVjpxcT0n5d4zBU9YZwb5yZ/W+H86B
X-Gm-Gg: AZFdTZfL+p0TKMXxZo971yKTDi2yknqWBwlYqmdsqDty7RkVQGsEzj59KasMEHvBlJ9
	KaUYNbUGvZC6rH2GicxJh4LW6uoK4qcu4wUFrw7GyjhCEv5zD0/QZkryd4pLdC3+5NLxKALLJIX
	h96W7pZm2pFxtaRo99Vk/a/ql0y05AbAiDLm/faU5YVGnZxlJo5RdOiAoBwnD2POSFnhjiJGQGc
	9gi5Ir8P0NxXaQ1IxvZ8FgRoK8ieQYfH1S1YNFNR074DQjc6xr1a+cyCzpbxaIB8XKBnaN+WS0w
	/Lv9aPf8xXmycY68FukdHMVKledIe57y9ALH+IjqkyqnaoqP/FeORnzF/Jfsuqe53QsAGCO8w0v
	Bm/8mpgGsTSDfFJc7EoE7i08e0zqPFccHPyEPpqWLqTBDvk6RfSE3qgmGjDijjLk6t9QMl6O7QH
	wnsVop8WLdYSqlJSzGIHWalHr8BAcy/LthKAuq/FZwZEFnYnzxKK1Y6J5/GPDTX4LO0mGsUNO6U
	75LfcYQuJWMlfH6HRen91U5HPQpqypK1tdszpzKblGMCXSgVa91zJs7oQUI+kJgN5nPJDh6uRHx
	f6FBEF/OF8wgJ61W4kFrA95F2rTIHLcW4jp9Pm4YqkEnLCysUIQyFEO5/Sptuka8rp3Cd5eHty+
	v2uz4s7F8s+/VJmK7NpNq8S5Nb5BElz7Xu3igpOSWXuafQrFtLUmnmdulGQPJzMO6bmUOmDND68
	XsiPKe+imbpe30N7o/zYl810CBLKCbDbFpXiyHx0v9fCZU8PPQhdjs
X-Received: by 2002:a2e:a912:0:b0:3af:f7a4:d26 with SMTP id 38308e7fff4ca-3bba1c54ec1mr8847831fa.3.1797545683010;
        Thu, 17 Dec 2026 14:14:43 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bcb63d341dsm1338341fa.12.2026.12.17.14.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:14:42 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Fri, 18 Dec 2026 00:14:37 +0200
Message-ID: <20261217221437.1661201-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayQZCLqM0LlHuwE3@linaro.org>
References: <20261210112606.345505-1-gabin278@gmail.com> <ayOy1PRglNF94bO6@linaro.org> <20261217123138.1270980-1-gabin278@gmail.com> <ayQZCLqM0LlHuwE3@linaro.org>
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

On Thu, 17 Dec 2026 18:16:56 +0100, Stephan Gerhold <stephan.gerhold@linaro.org> wrote:
> Using a completion instead of a lock for the initialization race could
> fix both problems I think (untested):

It does. I tested it on the same two kernels as before:

- Lockdep: no report in 6 boots. Your first version gave the cycle on
  every boot.
- Failed open: I made the open fail while the HELLO work was waiting
  to send. The send now fails with -ENODEV, probe returns -EREMOTEIO,
  and nothing hangs.
- The modem came up fine in all 19 boots, also in the slow-probe tests
  and with the ADSP running. Modem crash, restart and reloading
  qrtr_smd work too.

> I think this should only happen on allocation failures, right?

Yes. Only devm_kzalloc_obj(), devm_mutex_init() and the node
allocation in qrtr_endpoint_register() can fail there.
