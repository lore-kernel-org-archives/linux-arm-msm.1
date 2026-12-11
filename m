Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006490;
	b=fPLAx8yHZzH2u0n+iA4FqfnSHwTe01JiNEZvICzkVL+Mr66EAKE4IQvNcT6ICz2ynaDu
	 3CAbyLgb+9Bf+0WXKwTI5MWewmKwqrbEol2b+AaWmFa7qikGhjAAEKvwHAJCIDNwakgho
	 8n/uxkO47JH1ruk3kGusYD/JRUr0WZ9GRsv1dzaq4/3ZuGUGwYlNs724viANztyFtJwUw
	 ryl9yoq/Efj93GSLSfxeTX/Ub/yV22PXhH4mx7xo6Ds3HnNHjb68yqZFkAL+NSVtBD+tv
	 mxSPzystUTqd/HjeOwUXdThVk/h3pXiqnnJIS70lHDfMdmmV9rDihLzFhCbzEb5MvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
	b=FoIkSJ4Mce1cDas00Ki4SziWtAFAWQL1pwVi4PQr+Um35WWiB+AH0o8UmCLMqIB1jugP
	 eQBjESM2NRol5S/7WtzNE6ev4oqBXVJRuuMak9OM4WC/vmO83yvoyKu1thrQ4hE57a9pd
	 X7YjbI5dMRAieZs3DJuGstZpdu0NJoQdAO0OXahNf57V8GhpgiKfAxlsFlEvZjF6TFQrW
	 g7jkBX/Hm2JxAvwS8aRbdc7z2pt11YaO+0SEAWq5zaea08vVq0VCWhZD1bbsf4DUGLrJW
	 7fWXn0gGXqxW8x39Nx/ht93J0oFIp5rq6udZuNRFK3ekRjgzTi3FCDQgmB7IXnrELzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCvKFPxQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39F2606A69C
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39F2606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCvKFPxQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385d8a00598so1585256eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006488; x=1797611288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
        b=uCvKFPxQGPt14ihLGen4gaxGfc6URVesG/MFJ2dVmFRgLkvGD5fsu/zfelbNaiwkad
         hFeL/Or/weA86O2tHkM/rI8SoCFpWk8A4TGL6fMqh8cwPhreLgMqPFb7hIDqfLMqa9eb
         fRxvwXhTQJ6+zVE418lZgD+cSSgWL1OLylns29Zk5ryvjZjRFUxp2xPOdY8El9V2ADhG
         cbzb98ifvZlHid1jwjqhFB6G6XU6f3xzh5bctyO3fHXsSmcBxG3zwEW3wF/6T1Tx3+St
         nzBCqEgb6sweqWfoCDSHC3RnI4o2V1vWKeuJpjwmGM8yozXQ3jBIZ7Hx8OmKqBQ5+t4g
         3q6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006488; x=1797611288;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
        b=hp1HRTvR+3GAK0ZBYv1MLqHbqHRROxKVyYenWPtrzhBW9Qroc+Iwt871ChJN/sL5Jb
         LiDIv7u8XbfWe7UwAZNBgrodd3fO/mqvRPpE7ZoL/hwAADcfj0mTZdcptH6bva30bR3e
         Qw6ooos4nEJ5cJKmBuUaBmw4FLkBmo71rrrrGvYUir2SjgjXkG8BpRgw2/n7Xpy9vK0q
         eARQdFxyDKdfmMo0tOzoqVK5lgKUdBSClSLgvaFY1AsxXBd+PnrAMJqSVm642ZAWyK8/
         13ozvaTAfsCBD75DhPmWO6fcMhBxE0DaQ/LfoICwIDqL6QU3LGgUbPrCu9TLg/MPRXaG
         zfwg==
X-Forwarded-Encrypted: i=1; AL+hErEKQVOItuPNtyDpORsDhFThnYET2IRuExDUIIX45fsvVv9Q4SXRlmhcr/IW45tzpSJblG9jG9QMlpb+Q03c@vger.kernel.org
X-Gm-Message-State: AB4q+uH3QhSEWUfnvDrKTuxSlrBgsZ/VZBa3od7aHH0wqPQW44cX4J8P
	eMPrHeOXiVsyRoKMEkK0rex/06Bw33h4vXy1dm9KmFgKRGE+dwrJKhLP
X-Gm-Gg: AZFdTZdBvbXmg484I8jl+D1ORGDpXwP2vO6rM8PSAu366aj3jqZnW+jEzkg7lTbVc4l
	bbbvoZBCKfsJTvbPL7NKosRmTYu7VV3kK/p7wgFcmCAxaMFS4aTyszeox208AS9Ho368SDumsEi
	Rz6JDeuaTSWQT8hvVO8TfT77fYHRb573/a3H4BAbunwaATzdiSpFCrSUFzV1q4F+7Z2pEIolJY3
	xxYIq32gHcdzRCJGRdzFZJ2jdUwumNuMV8y8qzrbvSQ3IlGAhmB/heGMf2tD5uL/AU7BYk8Jd9S
	ZuAiBAzhZLGNLeskROHJma/2swMtjhVSlCJLnYotWJrKWY8JvNsolT2l8HLnClWz09AdCzBJ75n
	c5aeHTU7pvC2XEFcD27YWqyMqGRxS2OnGNOdyVS8sQLBLa70Gry4tSElkmBhkubM0Jnmx/7BxwZ
	2UzVkvJpNQ8RLoJ2KqEmcPT0YMduINUZy7757X2fOUhtstnJOnui+8lfH9rkSv1iVmCsNP1gbPN
	zxyS9D0imbFljJ2gocCfog+pTPqwNRGgWWkyq/Q2DX9jo6drC7FxBglOj/0sFKUkOWaPwJZx5G4
	MdjgcTIgQkwVkC/Iy5ohbw4=
X-Received: by 2002:a05:7301:9f04:b0:389:a992:beeb with SMTP id 5a478bee46e88-389e3610331mr2849441eec.14.1797006488001;
        Fri, 11 Dec 2026 08:28:08 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm11279220eec.2.2026.12.11.08.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:07 -0800 (PST)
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
Subject: Re: [PATCH v3 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Fri, 11 Dec 2026 13:27:58 -0300
Message-ID: <20261211162758.2939006-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161608.1773-3-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-3-tvlad744@gmail.com>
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

Disabling notifications after the connectors are torn down avoids
the timeout: connector work can still be waiting for a completion
that only the notify path signals.

Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
