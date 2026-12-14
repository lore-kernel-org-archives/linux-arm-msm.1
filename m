Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260300;
	b=x6aYDIp8qidxa9eAS4oNW4N13GnWho205NDiGJdJJ8Lo66jtbP2Nn0tmx9HIMdcm2GSj
	 RSccKFIJ3j5zP9nbmSj3gAeeA3hLLePuALnKbgmeN/XTscguPt8ViLIdk8Ojcb8B2TT5o
	 mFXr0+Gr268qYPo2MQ0SB1KjyRzLPEoDUCKWQbo/4BTYOwfNwXOBsCOci3y2nufdroYLY
	 yin3Cu9VDJ3LsDuhA2JCYyd9+q/mCxTY9aQE1ZZJ0JhFB+lRgcvDkIUB2jsOiOk78n/M6
	 X++XPdTnzxzRLvfeaF+OrWWCZn5dSnIkDyvPB9MMTnfUcV7sSgD3D8bh5sNh3WDLyBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
	b=yAeSxr7aNEQ+qVTwJofWAlXr9re7tAEMvSspc2L0KLI2u+e+ZQxRBd0ER6ovChzqrIqB
	 F/xEsW8VvwQkGn5GalrDYSwEYkGaX11dt3PbRU7DrQjZgJiKjkLyhnSDN3e49hW9uZpQt
	 jRo8C/mE1O2KzEalsACYSlp/w1fC1EsrU7QzlS1pp9cqJnyIBlXnrAXIESc+i5ZcpQB/V
	 NhxzFvSRHJEGELjG+uo61CFLfptNNHsTB0F6mXFwoX5udyOPNcS8u4CFDq7Xd2gOQImj/
	 Iwg6BYsG2PENykjcEIBTyqVNnPXFh5vkyTBri3LMXvBqz/lvWoS/Z5+bFv5rOx/RmfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/H/tjHr";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C47606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C47606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/H/tjHr
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so17626005ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260299; x=1797865099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
        b=X/H/tjHroE9G4kN7gbCGLjAK5dz/LlK2VzLSYXSONmgP1yYXtayWliAvN3Of2/ZmTq
         wbCbVqC4zUcmOqxi2u1benmIfcHcLacc8kXzaIFx5o/v6t1B7T4xpD+DVkG3FLh42Ybv
         Ann6PdY9IhJpU0n1VQZB8pr2+hp2NZgKbJBKobxmk9uWvp/rc/2EBqRELlBwTuep85ux
         UMvM9z3NiURRJGvz/88CzlfQTObsNmdLJig9RsW8XgysxUbLgNQWmfARfwglUrmzdROV
         kwwc9jFN5H4X5wyNTfTgVWL2NPLULAzz//PQosWufJ4qPxGWVwSEegNuy4BpoBapvPIQ
         poqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260299; x=1797865099;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
        b=g48q/Vqtg/mJLB+W3EPOQTEWDbmSH6rqmEDquqdNxJkDx+azWcnSAj4xf7wK66eA9N
         wrG2b9y8qe8Ywuf4A5NLeXMHGOr14fe3PMyj2mM9KzHVQWGoYZyfgD2mSZk8RjRxlGmd
         aWaRkyuVS3MMUmDBiz6W9Ht8pKzItJxx1DuuqoK0cOo2HQLdS4L/p4VMGZNGblYwENXw
         esSXnu3sg9qd1IHsQt6rilZotDq/LWHEm6Fo7+IsBii/+dDz9WhcM1qUzwW5qKSVi5tY
         dtP0+DEELBlPNUO0Lgr2MYsr7tdLYIzU9kaUCrHs2+OAPq4+Kc7m85jxwH0I+miAxku0
         KJuA==
X-Forwarded-Encrypted: i=1; AL+hErH6db1+Su2nmKQCONOFPhLMA4pvD86SIXiBljHjWxj3Wxw16JmCoaqgKYaFQQl4nvhwkrp1thx8amDlMqi6@vger.kernel.org
X-Gm-Message-State: AB4q+uH7L6/40YIts8vQOmVjTwiucFv0JhbfaAef5cDR6/iuZjxbuumf
	ZQb1ehji6BuaQzSu240yH204wuwcLuEsot5rzcKrf9ojpf9hV5E4LEw=
X-Gm-Gg: AZFdTZd4bHcrPK0t+MN2hKFYtovt70DkOB/FkYKBXrGWbFZp+Kw/6NY9F5RwPkPmYgf
	3t8sbYMtO80XCK5lJXk2G+aX7SaHqMNvv68FZy/lCluqwWppKYdzDKe2Q4lQK4qa5VPlwYaE7fn
	9X+VPK3KcGAlLmGzSo4mQMSist6HUcwC0AD+pzDS9ASSkXpLlpOGaZbwc17kOXHg5Och8LRq/7I
	48EVOeKuFMTz50dx6PyaKN5LQTQjTu++TG92RtQriJAtwhXENmRpPD28sfEBcG2iD13zJUQzWNS
	BQWPlj0NlX2MKiy9iWr8iiLmlD/Eb79wiXcrhAA2sMhXssk1lwXyW20CaBSg4yIAmg41nXtpfx5
	oUxh9dktcAl+SukLercRTl6vqYWwx8bvnXoQRbhtflJK3PHFbruUgrRfAxcDkoKQnPNInDMt40D
	10CXXbVr6xsbz8qMSQY3g24zKDVyjWUTHhiAJniv4KteXDcbcDUB3bH7zQXnsHTcfKWbpXqndld
	rCiEuBmZi12BLUJKbgz+0ywLrZFi6Me5yWqGtIgkRtOL8kJ4Qd+WKDQy1SAf55q50fhDBj02iYi
	s0Jo3mVA9HOLZ4/9HmlK61Q=
X-Received: by 2002:a17:903:1103:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f4a92dadb5mr55653625ad.45.1797260298790;
        Mon, 14 Dec 2026 06:58:18 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:108::ca:1ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61401sm48565535ad.3.2026.12.14.06.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:18 -0800 (PST)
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
Subject: Re: [PATCH net-next v6] selftests: net: add tests for the QRTR socket family
Date: Mon, 14 Dec 2026 20:27:37 +0530
Message-ID: <20261214145758.46713-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179725916162.3136.2291633406072185535@kernel.org>
References: <20261210114029.32352-1-muralikrishna2444b@gmail.com> <179725916162.3136.2291633406072185535@kernel.org>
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

On Mon, Dec 14, 2026 at 02:39:21PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] Running the new qrtr_endpoint selftest on a board with an IPA
>   modem resets IPA's record of the modem's QMI state, and the patch puts…

This depends on the ipa_qmi.c fix [1]; please apply it after that.

[1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com
