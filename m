Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624221;
	b=wRxseKcKLmdA6IcqngpT8qxlUFevlW5a1S/xrr0GIv8SPD0bWOu8WO3y1sdJgwB3OkIZ
	 mOHeHllrGzTbK74RIkDj7pSYSljE9Hi93dyR0/rUlWZFVcaYvQ8gNMKMmOhCDWt85wsZn
	 1B4CaYuGokiu72cvVTo7qsvOTKPKitOS8+yoyelPdIwrX8w1hbbgtDRszjwzLBDjhIofz
	 obWYnXYUqib6MmsQBY2h1XZ2XlEbW8uZ536VrhzNxDzkXHF/N3Y0TmZjA7KGnRePposxt
	 DLDVCjiMF+GM5WMcJ8Fc9XiBGUbWfv6xtalok9G51OQRqlONi4Ts4ZAXGtD098Z3YkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g/ROct2J2LcDwGpQNH9Le0YoXlaQl4lOEStILTPZoOU=;
	b=FL0ha4fRbcdk/dHFsurwdqid6rWvlb75TxX8CeffnsYHkvxXJ7ioIM4ZrV/2rYTIpQLW
	 r2oCt4VjRUYeJ2sgHARKpk/S1rUo2coG9TAWhqn52BVIIjomViX8FZBVX6DP/2gg2JnUO
	 uPXUFeDN2yo/Aus61qqhqW4ceG/+250aOByjbRobH/IZYVDiwa+BUXHeUMDCauhelt/Gd
	 PadgXzkpSVp1DQoEszQwZlFfUEa8Zm8LXBDoxtwMDcpz0nbm3NyqJqLHmx6zEgwZvgwXu
	 x1LK658z6DccqWFviKDWySKD4uYBkQzqRJMdBaZzFTm3iXFcF6agqXMgN+i4+HhtIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+HhbS15;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C03D606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 06:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C03D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+HhbS15
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1521c45a248so2392509c88.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 22:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796624220; x=1797229020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g/ROct2J2LcDwGpQNH9Le0YoXlaQl4lOEStILTPZoOU=;
        b=S+HhbS15/EVxlAJ+5av9K7kBFf2jgOBYOYu/5Fmr7GU+wBQ0LShi3BYPIpEA0D9GQZ
         gkMolTOuCF2dRZuSNvlRyWqZKLPWWwu3ttIuB+4AL1ey5K3o3aOtusAwUHUMK9OOrKgB
         aI2YR+ElOvxLTzUQHB5QK6pDjxURPM5O+RPt5Gr2YeeXzRJ4CmtQbJb0+jXAJczGqlvU
         tW3JSa/XnK2yASoJcj03huLsp2MQ1J09o8+CzbUbEfakdY4hqOg4mMH4QiT++V6+tzg/
         C7/jgGYCpGs25EHgcmsoIHK7vRAlrNPgh6MEYY+/Ryy0+47LBmvxXN5dZC3VZZnS4NJx
         Bqlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624220; x=1797229020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g/ROct2J2LcDwGpQNH9Le0YoXlaQl4lOEStILTPZoOU=;
        b=MgCRqLEbX1eUSSBuXHy7yul6j2VAXJuvyS9mATKNcW/Y52t5Vde53HR+XAOE+lGNwB
         kBmzVjsbUyHiJcU/5lDkJu/lV9hgy3caxWYNhmPHfkm0px9DQMU0YtAH4djSVRUHDfij
         biDIx0OVydRR5VXqfpyOJ2JHBGygjeluyH/HS5owx2giGt4+LVkiIOi0mQkb4o2ZKaUK
         Tgi8j9r7IIC9gw4grb+uDM/f3lCb6D5TP3Y+w//b729ZvN1cT73q9xFmaum0WOTVFiUv
         lzRWUrxJTIeqIyMjgPYX5Vdb2dQXCQ75a+0/Kq3vfeB+KFPuzUz2uW5nCZ8l85p9dkiz
         5CTg==
X-Forwarded-Encrypted: i=1; AL+hErF9NWps/OcxwXv6IamBEVU2+ISg8Z2kzYkF8ThDVtF03FW4964G0oP2vhwNChLhNyB00ObO/y149QBUcrVE@vger.kernel.org
X-Gm-Message-State: APuU4Z+/G7uOlKZMaYZOu3cJqwT8G3wiTSKGB6yML06fy3TUKHw03Kb/
	FwowrHQPi4LsmF8pRUBxSozNY8HAxM274YBvHuO4K6dJUs9cDgSnwvY=
X-Gm-Gg: AZFdTZfGWxhJTsD0vCH363/O1+AAngo9+26VYIQkqVvUzSYMv4qoT7HidYvexC6ep1x
	l34/74hhFIaoSdDcdv8kSw71l3kufebc7f1/wTkAgoYHROR1tuaRl4MzBpfaV6euXkP+TYLhSz4
	wfwytRckN967nKwXCsTJK/ZbMXLNEA8OAI1hUbS2DSGERepuS4bkfQZlSulRSJZchAKbyZvKdwq
	Ox7C24qnW4A/0KwfD9UM8+UHQOBIwDQLn2JYGOQ3DzOCP/EBMgUWEFX/2gsWbtEdptJEUadg/Um
	t5bU/8ozOX3eyKrWF5h0qO89XyhPcfEFKoCewWdsJ+vzD2GptpxJ0efaTHW6KBI51VnnselAAXv
	xIRC84vniQ1csJcGf2DOV48ZC5/0AqhTiuGB5N7U4vmVZXDSKtrI14nfpvWdDVD9RN+zUuW5ss5
	l04MPmSS8OTPoM9i7py1cvCHce3B2p7wV9bimHR58sjrZXK8SuMNtxvXMduwG/MrNLuAsZiHnn9
	0djAWuVh59w+cEw1bh0xFEl3qCbYcbNt7pKxNeypOJQx6ySJEy1Wz2Iqyv7uKH7okS0mmfuGFZB
	50LmvElwAFZpneEkrNCxDQ==
X-Received: by 2002:a05:701b:458e:10b0:1b5:c1c7:6a41 with SMTP id a92af1059eb24-1b5d70fa997mr9578272c88.23.1796624220437;
        Sun, 06 Dec 2026 22:17:00 -0800 (PST)
Received: from localhost ([2a09:bac5:3fa8:7eb::ca:1f0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm36673479c88.0.2026.12.06.22.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:17:00 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v3] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Mon,  7 Dec 2026 11:46:08 +0530
Message-ID: <20261207061625.364368-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206002248.1636316-1-gabin278@gmail.com>
References: <20261206002248.1636316-1-gabin278@gmail.com>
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

Hi Andrey,

Your patch closes the race at probe; there is a matching one at remove,
which this patch leaves as it is. rpmsg_dev_remove() calls our remove
before rpmsg_destroy_ept(), so the callback can still run while
qcom_smd_qrtr_remove() calls qrtr_endpoint_unregister(), which drops
the node before the driver data is cleared. A packet in between reaches
qrtr_endpoint_post() with a freed or NULL ep->node.

I could reproduce it without hardware: a QEMU vhost-user backend plays
the remote on an IPCRTR rpmsg channel while the guest unbinds and
rebinds qcom_smd_qrtr. KASAN reports a use-after-free or a NULL
dereference in qrtr_endpoint_post() within seconds. Reading the driver
data and posting under a lock in the callback, and clearing the driver
data under it in remove before unregistering, fixed it here: 120 s and
about 15000 unbind cycles with no report.

Since that touches the same callback, would you like to fold it into
your series, or should I send it separately once yours is applied? I'm
happy either way.
