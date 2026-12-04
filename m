Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427418;
	b=YQ7R/LvQ/KLtn05ZoQQxpd+hIlX5jVbM6kiSXw16wnsSeMo86vbJxZRMeasU+qLt3T9m
	 +5GubtyPHP5B5kOY1BYCSGc2Q48FqzKM9ZUG+Jd9b26ra9Nx+itFtuU34fqMiFPK+nwY0
	 MlBDXoOihUtSw0k3yTh2+WbLWfmS6pOsb/BxUfSoaNMNP6QdPcGawarFCTyMLuUI/w3hb
	 MHeLiFgi/QM+Y13iVAugvY+UDq0klpJV5QIzaOKcHv/3n9epU8xD7MAEjqqlDE+9ElixY
	 KHkOE1CJcyqAnSwLyS1jAsYgmxVQDghzH7tMvu+zzw4vz7EUnJnMH0Kz9RDoHSJePPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CsUlrB7wXP6GgE4uJuBuPY807UOW9SDEKZrb+oRulcw=;
	b=2RUxb/SXJ1GZsbykOEX99esSfGfM3qZn0ebzTWnmBalwtnqYvy8yyrjH0Zyb+ERTiFJE
	 4tkUH/RqKxBGOYfvHnQQsrUio6Nx7j/ZkUsgHcaqVzswzTtVlsQpDM3bMQM2qteaKJHe8
	 bZHLPcNXUm6dwXgmZzZafpApfMVDB6fGOgKLyQEnDMpn6bFbsWHxrrtK+uvxovGVkE1nk
	 sBwv+xAwbd46Q5FwZp8T2VIjLt6UU3uEW2o41dIYn6RF83nhpfErn7McJUyXHGYQAVxWl
	 IdHMfzILC9FmNYrIPgitTdOGvj5eCICoJvbWjD2jdJgEW7eeNTwdHycZqeumHE0gtmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3zZ+D8a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBB3606A6BC
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3zZ+D8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35E8E1F00A07;
	Fri,  4 Dec 2026 23:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427418;
	bh=CsUlrB7wXP6GgE4uJuBuPY807UOW9SDEKZrb+oRulcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H3zZ+D8anlDf8aEGy6v5Ucv/SvGAyTYNuBZKSmL/9lJeAO+3eYoHeog1M7hAtxv8F
	 I74RpIu17arQ4SJ44psjFPSGbk05Xo+qRa4TGPoSjLK+zyO55V+yKCb7hVMQxFVlUJ
	 vEYApyBOwmFNI8XWyNK/1/FqzPDPo4NBW4n44htahSlbFYPeuxVZl3T45N/fAAE77L
	 lp7gRnxW4azIfaDPcDWozTgM37Xw2fpm/nPYy1UZaS1PRz3R5SfLxlV77IKPTn3D9Y
	 lJWOpBZ4XFZiAAkFgnzo8oCFAvmfj/JtSs0mSsJWW4l3fn+K4ebQnG6+xGKpZ67fbn
	 wdvvjs+PYMxHA==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Aditya Choudhury <mail@inferno0230.in>
Subject: Re: [PATCH] soc: qcom: ubwc: Don't use swizzle-enable values as flags for UBWC7
Date: Fri,  4 Dec 2026 17:36:17 -0600
Message-ID: <179642739318.1649732.17278903278512311345.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125-topic-ubwc_hawi-v1-1-235e2e6e62fb@oss.qualcomm.com>
References: <20261125-topic-ubwc_hawi-v1-1-235e2e6e62fb@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Wed, 25 Nov 2026 11:02:31 +0100, Konrad Dybcio wrote:
> Since commit 31e1c3248586 ("soc: qcom: ubwc: sort out the rest of the
> UBWC swizzle settings"), the flags field holds swizzle-disable bits, not
> enable bits. ubwc_7_0_hbb16 still sets it to UBWC_SWIZZLE_ENABLE_LVL2 |
> UBWC_SWIZZLE_ENABLE_LVL3. Its BIT(1) is UBWC_FLAG_DISABLE_SWIZZLE_LVL3,
> so level 3 swizzling ends up disabled.
> 
> Drop the flags so that levels 2 and 3 stay enabled.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: ubwc: Don't use swizzle-enable values as flags for UBWC7
      commit: a0d9848fc27a1eee85241e742ae4fda1dafaeed3

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
