Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823714;
	b=EplmMzmElcqxBCU+XYGQ9Ls9Ix7/ymErVHuKqKXcvwKie51kg9Ydg7FJoB80dBJEHi6/
	 tLUfAv2jMh5+lwk/kXykAzY8uryKHX6hpqv9eKhET8ULhIJmq7uV3C8auG891/BbsAa5v
	 HNmKqk6NholQBGpiACFoPkQdQZgjyToxlGAkOVdAT5d8lRcHn7+zirhYRY1/HI0kZ4ZBs
	 vu8vPirAX4MePBZYpJUqyCPgCPlUqkAmept0K19qhREulXhyLmYFZGqwWV2NkIwGRid9a
	 OiTpeS3kcCKv52SI8KYroG+YhZ8H8F8iCvoIRST0SluENMxn+bU6QuO2YjWwnrz+rIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iqGZa/eZEXxWPykbQMdb2H+0mFkin37CARHBy3QInFU=;
	b=eahYYG81LR/sYU/j/weD5ysfY7J8b6bLw/7Xycxth1hf4SFyY7JaS0+5+NntJco9BoqE
	 2zfq/WB6VASTVlhiGtWl9OydlIytYNc4BEejYMKN0m6X4tN5ADEizu65xjKMFEiQ8UERE
	 I+u9BNyeJM9psNPxvLwryHLVXzz5FDl1C39wlOMe+Ze0W4iXQ7GFYjLE4LOoiwtDVaKII
	 qPdTuW7UdR8ZA1nVzjh8/N75dAVHcxcOapiGvsbL5Hv4dTne6qBYedF/uwyiexsKU/cUR
	 miXdGdSF9TQN1x2h5BcPKNn2+0zgfVtoc2LWDNiIoxKEiKLV/0lZT513Oi8EbHgZ4sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTPKM2sz;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62E2606A6A7
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62E2606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTPKM2sz
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1700653c88.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823713; x=1797428513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqGZa/eZEXxWPykbQMdb2H+0mFkin37CARHBy3QInFU=;
        b=UTPKM2szLoO9DJ3zm0KYKXY23H5LWBeWP7EhzC7h9KmR639z8Wh5ma5ECN7UGVh52F
         IlCYhgKLCxcxo3/ZC6a7EQfm0DF7AGE573o9eT1RnAblTBfjl0DY7Z4SSD7PLaMtdDiq
         2C2Py5tBrtM3JZXv0+KuGGDzp5/S+NP4M/ynMkxP7YfAl6hRa3mQYdTf9oNK0cliYBFI
         4EwJg8jT4i400g4iREGyC55T/T/wodcW71ZJDvwV0i3d180HvbmwPEGUCrqQwXOeRU83
         bDuPqu3leYAS8lZJ/uTliMpoClJBHYGe/b6gfAu6h6BTO1nOqTz7kG8LcCb7XajLYWVB
         3n6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823713; x=1797428513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqGZa/eZEXxWPykbQMdb2H+0mFkin37CARHBy3QInFU=;
        b=tNwvErYtGpjLS/Lp7xLXQUlJUGt1p/k86QFpAuL3Hl92iwWDq8j0MgFbyy2trl3x6X
         /+7q+62S5+PWYIL4Ni+IW+XGwMo1jUpTLsYnCjSlVNxRzwme+APKGhnsL7B+eqUIwu04
         +PRjiakc6lm9KLhM+DtHNt3zGuNAVv1nlfMnWaRStOTTS02ePHXMvETFFq/PGCHwPF7y
         dizxcNlp1VSIS2AWoa1fWKvvsZ8ry6urq0r8HLOoBuL7rhJK7vhBjhGQ6Xl4T5Gdyu3y
         D4cuBw9XQlPLGNI5HTZC1i7F0Og0NQ8OG8tivfgSg7zSTc9LZwzDO/XhXOPZ13n6jSNb
         PZdQ==
X-Forwarded-Encrypted: i=1; AL+hErE4cHwfxLSr2TfoM1r/H47kk2CYEC/8JaJCtAYbDdTIXbDEHpFoDAFK9Y9+igzgQsZY3ZglyzWMmjcd89jt@vger.kernel.org
X-Gm-Message-State: APuU4Z9PhmWvoQ0INedRORu18SJUO+dT0nQZkn4ey7k9RAEOL1zyofKp
	daFzfFj9fz/ZPyDCEMwj43vdY7f85bJ8ZFL/2YDC5KhwUcJbNhYFqOSO
X-Gm-Gg: AZFdTZdMUZdtEacZV+wJo1/1B7buz6nhfaCZcwdf3udvp2JtPcWFxzx+317mg8Z08H3
	r1ZHXeVgq4ZI4HwdDd8e34jD9t+chi97Op3yOkDjeLAmYFDvPO+oKY6C+MUIKgp1HxJL9AxWCIS
	G+u2vo40Jm/79mRMHlFFaxS+Yjs6A1TTF5AnU+K+PstcXolgkueIu0y+2ibkdknqgHT4OSLbNhh
	60Ia260Wb+ps+Wjcxnb+jZymn7IIbnfkF/cp/wB56D7qyjcymIsQ+XexCntI8lZQnuaTeDDStH6
	BwgwBgmqp7EK98dcxlhM5ep/II1ZGFSL5ZZyftJ2MU8c/4SOHZFQywBZKBAjGWdwr+ViToIEPpg
	0JB3sQAD7z0EhOm/iMmpa4Fhl3aT48nJbTLxV7LvGZY8UxmtKxJ1/Cp7JsHCaoe8Bp1CeoePsgM
	eM8Ymr6XmIl2xWcXmwjwzz16ZG4AYApLSaU3M2ZAM6R8yO8EJ5XrTIYqCvJbqxOvDNS3VlHMFev
	IEd2mbTC4VVVOsB/X/Xcw/hwKj0K8X5ab61GMofJTniI1F4hDi1FuPwDrYUfPDzfXu3gPtkmEHa
	ROV8GNZbDJZdmzOli/8wDBGTUGABH7KhwzvMwDWEp7czqkayzpaQnBfPvDgjrxP9SShR8q9PEnO
	ztg5fgUocle63A4jeHF1GlIjGAyN6PWcPZMMnbpr3RQ+YOKZnsPbmZ+GWYxNUscohMr1yvEZKjy
	jB8Q3AVWbXGrkgCSSZ3xiQjw==
X-Received: by 2002:a05:701a:c9cd:10b0:1b5:c3a5:3f5 with SMTP id a92af1059eb24-1b5fe809d5emr2115106c88.10.1796823712763;
        Wed, 09 Dec 2026 05:41:52 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm9305775c88.2.2026.12.09.05.41.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:52 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: codecs: Use devm_clk_get_enabled()
Date: Wed,  9 Dec 2026 20:41:41 +0700
Message-Id: <20261209134143.1296-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_clk_get_enabled() to simplify clock management and
remove manual clock cleanup in these codec drivers.

Link v1:
https://lore.kernel.org/all/20261208111514.59108-1-phucduc.bui@gmail.com/

Changes since v1: 
 - Remove unused fields from the private data structure and 
   use local variables where appropriate.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
  ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()

 sound/soc/codecs/inno_rk3036.c         | 61 +++++----------------
 sound/soc/codecs/msm8916-wcd-digital.c | 76 +++++---------------------
 2 files changed, 29 insertions(+), 108 deletions(-)

-- 
2.43.0

