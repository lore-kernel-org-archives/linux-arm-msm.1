Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843612;
	b=agsPbolg+fw7V3DsTrrzUF7Wsm/TMi3bkoNm184ewRchCAhI+5EwiqCsfcEuzwZnzc/m
	 lAb+mnKyVgDjFLwFntsY1xSuw9jnA0cZ51BlT6evzNKTPah/9lG7Ia9yatcMr2qfEohkJ
	 9E84W/5+Hj9t1g4HkWRkxHP3t31ABarfxdvzRL2kaWlI6LtJbVqN+oi6Obnv69nnaMaww
	 Pt68XHfePX60kW6XV+5T80QA7vYku90EXN28Y4MNgXsKez+P0rBO0GacYN940meO7LgYy
	 YsSbEajG+N6QkchI9B7t7z6kuX48UZPFZB+IzSxS4Tt2kVPLq4Y7L8D8KCuBMjIZqyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gJyrxnKISuIh/VnsEPsogTSBPbgHBYqahkuMSpi7FAY=;
	b=L+lFXE5P+YX/bTvwOY4oTvuFxonLCPtdpJDMkmGe2xMSiCPyuxLXFIoWkZMb5fULyYo9
	 SFXlE++UjeJ6BsRuPwu5OGGqeuF68vCRD8kAJ4fWIrWZDPkl2d5RJV5+El9XG+1xc88RJ
	 zObZP8WRWIjmpyJRA2iC0sfRA+HBYh49j2KwUDCvldW/CkX7wg7VpqsVsOVjKgxGhvxLp
	 Y+4QzjtA5tyIJ65E0/IJeP14HZ2RKpmzfW57XWPqP+E7hWgY6smpIN4QOJZhUjY35d22G
	 9WrqcmgYDp/RsqC/ERT1/aBYBMnSuW6fdr9r2mgCug4m9eDna3NHIEz3436yOf4i8Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9bxciCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DD6606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9bxciCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E231F00A1A;
	Wed,  9 Dec 2026 19:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843612;
	bh=gJyrxnKISuIh/VnsEPsogTSBPbgHBYqahkuMSpi7FAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k9bxciCysYTpFYt++KKG0jbe1oQmIVB6viz436L8sj+6faG694tTqbZW5FMIKn4UC
	 weazLi4xACqKjOo4sCkUejBPAKzb1NEcuMvmfnesbI9PUu2ncVeBTjvuylfkr16Rc7
	 30c52jzpiabPv+3sw3pYBwsJSgcovg9iQjbqV5eQvZyifrRTp/JpYmm91PyNlPQquz
	 9Q7tP5V4Q/GzlUhUOgKNwpsnb1DhOh+Fqg0EDRWikdBCRaJYz2rQetQSZuRO1jwTS1
	 covu6bPQFdnAbHPP4kpBGssxrE9y/85WHdrigc9w1cgnLPcjWmIjUkhEbPZZdrrOrM
	 xEy5AX7+BZP4A==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org
Subject: Re: (subset) [PATCH v3 0/1] soc: qcom: pd-mapper: Add support for Qualcomm Maili
Date: Wed,  9 Dec 2026 13:13:18 -0600
Message-ID: <179684360150.665079.7309966180758046372.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208201750.4009234-1-prasad.kumpatla@oss.qualcomm.com>
References: <20261208201750.4009234-1-prasad.kumpatla@oss.qualcomm.com>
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


On Wed, 09 Dec 2026 01:47:49 +0530, Prasad Kumpatla wrote:
> This series adds Qualcomm Maili SoC support to the pd-mapper.
> 
> The Maili SoC and MTP board compatibles are already documented
> by commit e36a49b011bf ("dt-bindings: arm: qcom: Document Maili
> SoC and its reference board").
> 
> Changes in v3:
>    - Drop the DT binding patch as the Maili SoC and MTP board
>      compatibles are already documented upstream.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper
      commit: 584226828529dcf48627161c0f89d170fbb33c37

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
