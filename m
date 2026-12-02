Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170825;
	b=JqEMaSdRjQ0retLd32eOeBkOprtmO4Q9t5RaVADod2Xlfyjh7XFGh+I+7Xis+EkNyqb0
	 pV3MtF/8azCQ/c75O4jiSTA6djD3dNSKltLUcLOeEoExaYhBH+KcwEymUpbRkBI/cdpmM
	 0bkbslnsT2pO5T5p9NzE1Xtm3v5N71NEULYHNM5CM6YwKGAv1/mAfj+iriHx0m5DVJM83
	 +jFE7j4ioeXRj8r66aWlKn2jLl9HZEuqYfF6XFLNsN56K0Zo70qAqS9ARjTZt5WhmMzGs
	 Z0NfDLMCAaYrFSiDg1pdgvafeEfPsaFsQMEBELpRMUD3Fm8vDVFFMMKQVmY2TlFASiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p6gaQOCB+dVUOE0hDYc3eBY3LPX7Mc3Yl3dDEgDpBng=;
	b=t98GyjZ9yimaabymd/1ASM62swjrJwPGJFgYH4HlCBtoa+F19TTpX4yO0hUHPiM3TxHq
	 i02/ZnE5Oq/049roj/6tmPvvOtwjGUSBDBjwBp9v5MyPhf9zUMjxVEdzzrzzkWYQFPxrN
	 6oWkhR2WoKsmCNwXRY5ZFs+2O15BXOLL4wr6rQQ/5eN7bwC6K3tdnxlxk/yAj+5JmYNgP
	 JarLTxJ0DjAgy72OwD9nONUemsa6qTBG5kgaGBBYIrcPZmJJ8ecY+rDifcBGcCbm2K6nm
	 +fCxbsTDK5RWhILk+mlH0KdnnTIZhWH+b1KyfkzKZ3ik5mOXtvgu4rlVbzUhseLnChg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u26daS3L;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C406E60A2603
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 00:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C406E60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u26daS3L
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so7900011f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 16:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170823; x=1796775623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p6gaQOCB+dVUOE0hDYc3eBY3LPX7Mc3Yl3dDEgDpBng=;
        b=u26daS3LMa9sdyQzCMRhVyAGpc2Kvk/zHoYtznfGVIoSYNtHbp11RqIWYveQ91o7sD
         SQ7Kp5Tp3ZMR44qeNU+ufNaTvtxHQ5qo3Vwy0ZCIz9NeEcX1rtgwnSGNbOMO4J8p5rCN
         xjf6I2geiiHQiu/cL7mMPz6aqaMAL5gp3tujd3lurLWMdQBXycAT8i9Eul5IJPhrvDWF
         jpn01rc46LFiqoiRbqY9KKcm29Dcyr3NSr6nGEBtwdA2C81bdiSJgRhxC82nXI1pXm7Z
         p/zoBo2AiIG4PRVAf8Xf5ENpaWH0AIsUefe2Gb0KEK7ojVta94ujJUx8b8FRcA7ozlEA
         MUgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170823; x=1796775623;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6gaQOCB+dVUOE0hDYc3eBY3LPX7Mc3Yl3dDEgDpBng=;
        b=CQuq+DesdRPCG91sGGgcc/ZYllioZQpHpTsx7/Woi+akcqWlVg9b8hLLojt0olnBOX
         SzYn3yxkExYAGqZ3xq+cXZsf+XFcJP7+pPA1434fcoOcDPjo9JK/l+fuhnfuNdWlBuXp
         +cUWAw21lYfkguy1SkBCY5nm3FpJqOvAvPNu/QN32t/bKK0GuyOQZtRjo+icPh4duTS7
         HGHGqU164lHuUfRokQQlxqYP57Jdbx++7+TBr3JCMo+cR8coUXb2QL3SJ4mRHEHfyA0d
         wLkZEolfZSmBBUFGYI6GVQJmDMaXxGovM3bWbNVFl501y4tKoQ/ocQgyk6f3VoHJ9Pxg
         7wgw==
X-Forwarded-Encrypted: i=1; AL+hErFnLQwcqjmNmhY4aJ0VMtiTJx5B47X++iAqr4jDfIgCOe2yNZZmswkd67DHY6Fm++foUSQ4K2mHOTnz6fix@vger.kernel.org
X-Gm-Message-State: APuU4Z/7LHqmMDlTqZs+qgPgoROffxScadxm59XVK/13/WXBPXYVTEgg
	y1hnW4UaTpPvpcLFaqH0Lio6+dWpTzZVyMfufxSeER7JXHAeUlNUozco
X-Gm-Gg: AZFdTZe6cN/9Xk5eRC4PA2TqnFtWx+onlI9lOs42mQ6LhWtruwYNvwOsja7p+A3/ddK
	t+tsI+e94g6lki7XtYLOEpKlElZ+Zod5h6AVHU5EOQ1q34lM+Nn6cz9Bij2lhl/G6k8r5PbVUm/
	/xF/ogeTAIr+knWFjwVyFAJX9oUImZ1GkJmrPDSvsm5e92cthyGt95rf6eJUbiw0GbvqKw+T1er
	alm08BbXEKeqJmWTPOzosgi/kpQ4Ms2l7JRtOYzx+imjAhtNrPxml714oFNOtoWhtKCuQ2CCjlS
	qLw/PpUJqrBfvT6SgeF3JoZ0TtuOdAOLLALp0TG8LvHrlxqs3gBV8w5pRuNj/2R98cV8s/igZpe
	rxt4uO5KQv1M4JI9X/f/0fjdDQqt4JbzA5Wrkd6cwiWIffhuKVxJe5D/o7Ee53NAAF3vVkqKoK2
	eKRtzk+NRfZIGNGZyAIRGR8GXmzoXj5EmlkJuwbCzPd4MYiKIncS6ADpRhzLF/VPVpIC+CUwPqQ
	Ykp92jQgOu6nmSCnljLMI55yE9KwyOt8pwuYkepubbLQLyWKp2indZ+LY4YbKOSODTvO+xJqHN4
	CR4X2q646JDQ4hewUqUkrEBG2dEfHCQdWEfLjAuTdMqMBvGEpD2827Xz+W9SDZCfFUbt2sG76TE
	=
X-Received: by 2002:a05:6000:4028:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4abb3956374mr76154664f8f.42.1796170823193;
        Tue, 01 Dec 2026 16:20:23 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm84526840f8f.24.2026.12.01.16.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:20:22 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Nikita Travkin <nikita@trvn.ru>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)
Date: Wed,  2 Dec 2026 03:20:19 +0300
Message-ID: <20261202002019.441326-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f000471c29351b76da4ae9b68714c1e4@trvn.ru>
References: <20261129001334.988276-1-vlwwwwww@gmail.com> <20261129001334.988276-4-vlwwwwww@gmail.com> <f000471c29351b76da4ae9b68714c1e4@trvn.ru>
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

Hi Nikita,

On Tue, Dec 01, 2026 at 06:41:54PM +0500, Nikita Travkin wrote:
> Is adding a new dtb actually warranted here?

Fair point, not really. I checked the downstream DTS again and there is
no real hardware difference beyond RAM size, so shrinking mpss_mem by
3 MiB isn't worth a separate DTB or risking issues with other modem
blobs.

I'll drop patches 2 and 3 and just resend the MICBIAS1 fix on its own.

Thanks,
Vladimir
