Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902681;
	b=GYLhjzjTpPccs3PySxF7b3YJXjIMocthOTMnoLD9AbaBVsQWNzxpugBEdxnOVPX5paw9
	 pzw7iXa5wH7B//yewy/1x/DptYY4uKEiPFF3U8EOgMEGZ53iT4hslvbBCX4ojh6jPoNPq
	 Z+LBkpKpwwzaZfjTDRMp1Cg01Cm/8U+1DmSvJ1teqTKPQ6lScsiFLIE9ArugCZ8XX7ieG
	 yVTrxpjqUioiMTAgLZKiZHiw/7/MkTX3/FgrQkWmZazRU16LzeNtBsBzEUPSOipK/bITD
	 WlXXijTDJvh/fhAkDYm1Pa1xsRvOdeq0u+NBsx7PemiXXYmAVKnxpgKs23DqRTmWhUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
	b=qX2U1GdZidcu89UmD+cXhwHIDMFcqi1Fmnz70OFvPWdJg11EhiVzqPwzMMYelq2TDNeF
	 5XcWBiL1JI+xvQ7yztA4uQCiuI+KkAQe7l9rVRb68nsBV1q7Q8A3P0OvyyozA8yUVRnSC
	 B6rvFSeGORp+YXVzw8CFTk4XAZrWwokRCbgYxvtatq9Yshu1vNV7EEf/jhKY+iUAEyV5t
	 N4+BA5jc25q+1ZxFwUv4CG4bYVp05XYTAEp3zggqIWhGkvPIrdjgvML0z9czWSRxNpLYG
	 UHW3fayEJgHi1zdoRZppa5rw5pqyEV2IOmsp1aNMLQIUSduWQg3G6dYQ5dNaJYrwYLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERDzdExQ;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA58606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA58606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERDzdExQ
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so386035eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902680; x=1797507480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
        b=ERDzdExQ7nAfwxqaAB4UpKIBAHLQ0k1U5UHE/lF2qSBw36ZNQHLk6S+2Ql2ji2fFt0
         lnFDrwl1sd6FsbONcsSdFnkHPK1rGs7yucM7qLdIOEq3ZpO0iqyXa38QWfo8Si1VxNXK
         wACF1/6j2c3pNEWAGK4gsZMMVtI048R6PS4e/yQoja0nVChJkGsug6d5wJaiqvhxcVaN
         5icCCQN3D4LOnSQcuSoOd7JnlZDYsXWGZHaRDu4QBJv7/6YdrFWRye2cT5oCbw3ARZKH
         7B14pElK7nOM2P6HIAxvv3JcTuu1yh+Fp1ugj2LaIzJggWX2hW3/vbrZq9jaSabpj6Gp
         lUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902680; x=1797507480;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
        b=a1ZdQsfjGK3jsxSdHzvSr2VqIaj2EnHEWnYSdHjVEfFgcaRQeg29yHS8Q4a0M4XMyr
         x3xTDF838l42IBNsX6sxZ7rzEqwBFEpq33PNjbq15RI/MxqMA+X4UTLdGQHpt0pEQtr4
         HaMkIDqFMySARtDe9pmEtmvaW0BN/OoR9MolQmVwggI2WT188ncugso9MDyx2TQ62n2J
         WAb9/kVxhce+zSR+beMh0ZVgbcojRKl4L5rpSBPAhy6Bl1vxW/O1Ee0BR8+jRH6xuY32
         LaClb7J1E5aYqrrQvJxNFBYZ5xNKiR+MsJKHH3mMrSHVWdho999sVlB6jyajnkKLIdAF
         8k0g==
X-Forwarded-Encrypted: i=1; AL+hErEGDLOiXwhf6p68f+nNjyxJly4yBzHxae0BjuvI7dwbgCiuqnIVy01pPWUhu8Yx5mENzzGkMu+ZOm7soAB1@vger.kernel.org
X-Gm-Message-State: AB4q+uGmdijPjC5Ij1PuZXJEiRGrcaWDUijKYX+JSApHPHx5MjStgb3g
	gF0fNJz1G+EwNIgypwmeq7PB95r3S2GxfmaK+89zMqIBhUXFp+R7m2M=
X-Gm-Gg: AZFdTZeoN39Ez5++uVf2oC9cRnqVWuEyB91oenO6TdDqvimIsWBJklHwYaGz4FwNgXh
	r4Li7cGIKkcf2PHESLdVuAm5CqkupteqYhMvDvgkUk+LxIEdOEi4yDGih9r8YCqzVusxbf8en9U
	OzaaOKD8k0eCDWCbevYT7WRl9HWeae4X8omFqnoAxfvbv3qFnugHW3jOIO2m69J7MIhg9BQv0Pw
	SbiatqeQwuA40Hr/MBaV0VbapUL0Mb5G9iRFcVNTWRafc1sLNZe4YHIhwIhGW4TKPHyytaLgh/o
	bgLrR7pf/NtyKtt2/MdNeFOs+Y//XHcieugEpTDglMteDjVstwXalzNZ2fIBwJWup3NzxOsN1WY
	tyEQL9n3LnYyRFYLcgLHCigOE2vlAKUAmnWCOkIfq4HwITYfUo9xEqUMiYQq6RgdslZbvQfZc9A
	0hRD9iec7B9iJ+xcVh4r2FPGkGfqo5DhImlNz7/eae7uFDQt19NFrxzXVZ31RAp1WvsXb/K3XIZ
	yuxQTobXQJ82T9g3AjraaPdisvC59eEBaT+z5o9r9UvsnNDM8ctrF7XH7RnaMxIs/oOxOW2jalB
	gzNzzWEHpQ7KgjHiVQOl9K4=
X-Received: by 2002:a05:7300:ce09:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-389bc225995mr5140701eec.3.1796902680259;
        Thu, 10 Dec 2026 03:38:00 -0800 (PST)
Received: from localhost ([2a09:bac5:3faa:7eb::ca:1f3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm21888328eec.22.2026.12.10.03.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:37:59 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v5] selftests: net: add tests for the QRTR socket family
Date: Thu, 10 Dec 2026 17:07:26 +0530
Message-ID: <20261210113730.31109-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179684187452.3148.12429880689347798825@kernel.org>
References: <20261207034410.311191-1-muralikrishna2444b@gmail.com> <179684187452.3148.12429880689347798825@kernel.org>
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

On Wed, Dec 09, 2026 at 06:44:34PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On Qualcomm boards with an IPA modem, the new qrtr_endpoint
>   selftest resets the IPA driver's modem QMI state on every run,…

Right. The bug is in ipa_server_bye(), which acts on a BYE from any
node. The fix is on the list [1]: it ignores a BYE that arrives before
the modem's QMI service is known, and any BYE from a node other than the
modem's, so it covers the handshake window too. v6 will say this in the
commit message instead of below the ---. I'd rather not detect IPA in
the test itself.

> - [Low] The comment on bind_unprivileged_port in
>   tools/testing/selftests/net/qrtr/qrtr_sock.c states a rule that is…

Right, the port is compared as a signed int. v6 will limit the comment
to ports up to 0x7fffffff.

[1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com

pw-bot: cr
