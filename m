Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006485;
	b=KZzeyti7hvzfpaaaaYWLqvZwyBGwvgWlKkr04JKmJZOyOcoRQrTe1OHF0Y/uIW60R6k+
	 iYWGIswKesiHIjwYLZT40IX9fJlgFnNzkjv0ACoXDeY9YlJ3X3F1yNI52LwlYldnGrzRd
	 ywB0B0YcRK1MxJ0gpNKoD8e+JE060+0nyfRl6YJJe5x/puWvpQ2sgoR94eMBJwGMmoXSm
	 MA/ER5HPeF0MUwvfm10yMdFrohomtXkMQ9gAfN1/KhmUJ5UaiVPXuFuX4UL+d4NpQC//D
	 YkyyIkVtylG37AnDe0kjUDVlv5q/wEOwjhwvf2uifDQ0rBpjZ+qw5bw5Z7u9Jl3CMNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
	b=RU/rjIuj7cZ5VJJuJGu6dXKJiQkoC4CEmTkL8xcTy1va4M6aQcdl66ZBf83QAvHEzyUa
	 hvrp5ojv6048e0l0McaSko/g8lndzGCJa6+FJUNT8VzkM9V+yHR6pITPhUXdldC8jEA05
	 fIv4vMKMfyu4A4y8JN70gjY5TB059zO/0JsJxJH+Hl5afogu8G7bipB6mRL8qsBgSfYfP
	 UdBomp30zwDOQPIQUQUPzPLx+rV/Xsu60b3+oTj26Rp5HdWUtXhP45nKLV7JTqaUi8KL1
	 J1VuT24TgwWqqi5zDVjaF6ULP7nCeD5QuxfMPQSepZYAPyfsAuz1bqHPe9WaROffouw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0txmlB/E";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41849606A6A2
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41849606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0txmlB/E
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so1615869eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006484; x=1797611284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
        b=0txmlB/E9+cnripnzJEuRVeOF3V6SS2CReNbJgRcAp22fI5+mzcbojT4SwS9nDObIm
         tI0jiEpLi5ucqjSiAh+6lBiwj26g2dNNoFlCR/eycB2rhJCwyQAoh/lc7dr0lH4wuutT
         s+UpvNERn9qiNKTpb/m1PNtVs/4/KVkECL3y52KnWDX/1C5FSPYXqehNId4rRFx8rXjU
         /PdZ2frWKj9BWgWO1uoOgs8fz+QcTk6mUwqgO5F40QK2TyFqExBOYxc+6O4CidofDwsI
         TWwBij1pRZ/Lsit7QOhXKLWBYgjasfvK2zUyIZL71u9p9SgdF9VW2wWvBB9ZQpQxVvpM
         +rtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006484; x=1797611284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
        b=2uDwGWRPAgrN/YaMB7qJOtLT2N0QQnqLZDy/zEhxwsaCRECwPobuq50olgjRyaytlP
         KmQfjjPJJ7FpdwORYrMALd7ITpSjKKmkzXzd7u0LxMr2xBhAATzoYMwK/cJmgCgCDMq1
         b/Z2SZx7NV8OcRB3GQgBGaG/eDx1itUoMA5bhVmrAMmnvCjNoXXepe+RikSctbO+j00M
         CqdfwWUJNPfBhFQMeOnBhgy7e727rFHm+5KnrxFr+goqmtf0WzGF3oiUbAOr2Jr5UQCB
         wIHlhDU78/Sde5aSJnJXKL68huINlM4yMtaP9aJn2kJOkPIB/RKL7YU1qXu7v28f87pw
         ypkw==
X-Forwarded-Encrypted: i=1; AL+hErHJxBEZrN14lMfqFw3YnOGe49xW9Fx2Vz7Bb4ZueMlNZmC0UIvVX6hza63/EezmqwQlqbOUJkvBK6MtXwAG@vger.kernel.org
X-Gm-Message-State: AB4q+uFmBSyx0k0j4maTvT2tvc/QPVFZX9lfhOBR6Mxy3BDzkOs2FcKl
	ITe2EN+s9EHY21Al1SIo59MlL6n0wCqFuDIZlVRbrLWSU8zEbz9nc48L
X-Gm-Gg: AZFdTZc5MWjgfu7abHKMqCKrDOYOl4IC2ZLXaN6VLnTJoqfGLZd75yxtpNJHXbAwwMd
	ClclYOSroCBoGha9y5dq8a4NLkEt4i0T4TNW2UAOBVPMZjEw2iIbtwW4MkSt1IWBJDtIozARuDQ
	2ZTdqDde6Fmna47pkhnAmvRpSv6ppHPC83GOsD3kve/k8ka9S+Z65c2DaUpee8mlv2itGbIZMWc
	uKtRZFevY4ByHuE85U/JqRLc/yCbE5vM/il5JDlIxWEB0DN5EZzrATDKWAfvEh5xOwGssj0VPNK
	G06eyRZZqXoE08hua5QoLgWDi/xiCyOmO7kdB1ENwhdxRE6ptM5nkJk4cHdJfwhq+KUqnWAKUU9
	Fo4ov5TZDXscFCjc88YmsswFAesX+XADhx39UCMfNzAgb+Pqro3i+W51ZoxGZOQN0+r171G4ume
	qOr7D4/nFdQje+6YssNL38GwE05MO66Wpy1k7n1FYsaRDT4V+kPsYMzAR37BDB3pAqDyIJNpjFA
	5vJSLWY+RiiDgTyHGnYUyQrrGbUjh0t8O71IlZZfqPzVX1F+iMQ0uQ5zv4NOylnLRhukO1XjtZk
	XumuIUXamCLixl+vDr6Q7AFadiUjbEvVECw8Ir8hrnwy
X-Received: by 2002:a05:7300:7c18:b0:387:49fa:acd with SMTP id 5a478bee46e88-389e36e3976mr2876469eec.41.1797006484279;
        Fri, 11 Dec 2026 08:28:04 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm11279220eec.2.2026.12.11.08.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:03 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Fri, 11 Dec 2026 13:27:57 -0300
Message-ID: <20261211162758.2939006-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161608.1773-2-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-2-tvlad744@gmail.com>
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

We have been looking at the same hole. ucsi_unregister() frees the
connector array and leaves the pointer set, and
ucsi_connector_change() indexes it. Clearing ntfy after
cancel_delayed_work_sync() is the right order: ucsi_init() assigns
ntfy while that wait runs, so a clear done before the wait does not
stick. The spinlock keeps the exported function callable from atomic
context.

The lock does not cover a backend that touches ucsi->connector on
its own. ucsi_yoga_c630.c reads connector[0].port before calling
ucsi_connector_change(), and that notifier is still registered
across ucsi_unregister(). ucsi_ccg and ucsi_stm32g0 also leave the
IRQ up until after the free. The lock closes dispatch through
ucsi_connector_change(); those callbacks still have to stop before
the array is freed. Worth a look if this lands.

I will not send a second core patch for this.

Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
