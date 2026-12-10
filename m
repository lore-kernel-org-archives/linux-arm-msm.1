Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913578;
	b=m4DVl0dnbOIi1XEcdYLiSh9KJt2j4bSEE9BDcDAOt+/8nTRPP6e7m3DuCdm8H6MmBVBK
	 ZfPtHkO9BtvsWlR6gT8khLpL9N7xDrwRSrivG9DiovJBc8xp0cXM1bWxhB5TzkfowWnzL
	 8pZmwgpJIG1O5nPF51pC+UnO/qA+3W2C+HbToMvC8GWJeBqx+BP2WoJGIO65rc87tLoEJ
	 FBsSfflDqP6dHhC3Ewe/P3ocxQH/yPuGTPTztamsnAowUQbbtcx4DK7fBQ1RfU3d47xYv
	 6OMy4JKqhOzNIC60D14gPj0JJYbTTPChGNTS1Q9WtTA/S9iCeszUQQfoIr+jME0ALOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QMJ3wfwoUTpIhLw+RO9GCJ8zLAud1ReVva1lON3Aabw=;
	b=Q4br5ps03Y/9QHYFCocYOoH2ydJIY8e+PU96pakyXayIKy8/+SC+/VWVMybi9U/qY//p
	 njsh293V76jjNpPxujdZq8KLHViOIMdSgrG6+VGzR63SMMjdE0k3Tq3VGtJQK/nHijhoS
	 eCo7RIft3QWDd/gqvHGtAOgLgK8Q7kQFuK6beuQFaqa43hExT7nH+vjDNnXOqpX+O/+rq
	 cCJpGchg0a4uDM937aAN4eFYyzZDN2Hw62vxUG1UBQ/EN4wa5xV+fp8okbo4HJwN/+Cmf
	 CaWYfRp5sOq03hWFEz5xAfP/um230tiLZuHziL3sHaPqU1USYkK4nq2isX6HLRYp31w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m9i9lFlP;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098DF606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098DF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m9i9lFlP
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1580920f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913576; x=1797518376; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QMJ3wfwoUTpIhLw+RO9GCJ8zLAud1ReVva1lON3Aabw=;
        b=m9i9lFlP5F99qfLzHOKDTDvxiOpoX8bE+nLnoOBQKyDBOLnr+ShICknt7cp402OHvO
         wzvgPIL9f2i0qBl0Yw711HkR6aZRQjmQ6nYTcUNvdndzUBuGgO580T7F/i876tYBmqia
         58rGakqtpeS3w3hJdmPU+B6E4ajnNICuZm4fWWm4y4lLJAqTZqEc7lg12L52GSinQV6B
         nranxRM9OR1iuoaX4zNuu8ylgdF9bPd/qDEahQGLo9iF3Agj2Wy2mYkOyP8Lv4QrFlGf
         Lr8Bsy5LTNplRGxtgQ+5tVmV/s1M8PqQ6Ej9nVceh2gRDd6pJ9lUVFNST9MeSFLuTuq3
         XePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913576; x=1797518376;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QMJ3wfwoUTpIhLw+RO9GCJ8zLAud1ReVva1lON3Aabw=;
        b=ZDAx8Z1C57U5oxg8Hj1Nl+HGrYXwnd9DCXwj8jhCOuh4LGC/TnlS1RJbBjkdG1ijHQ
         AmpIeO4RxqbSHez4Is4VTLRZJ4Ak4gmnT/SBLE5WcrFqxdoyMKTbX+QhQgBpxgHPHgIk
         OG+0FGnOVXwbS7l5Rrrb2rV2MJALGDLsBkBH9bPyR2cAU8jy82uRP/4WrQyc+ENvp8j1
         rkAA8Y8Nch6+7Jjh1yVT9BFT51/jiwBR7OeVH+ynMsWt/ReUDx4vpzBslMwJTpN6Gwy0
         qzou2eJRe5MKaHhVlvD8ayL5KHz4VWYkUoSL7cH2MRvJn0z0WsSMh14i6iAqebh4J/BG
         jOnw==
X-Forwarded-Encrypted: i=1; AL+hErGXtv9hZdEyukltyI3MjH8wXZhALep17kdy3iBr0pAb5rDQJwzXeF1B6vCxUqaVAJIfl60Q0kCKo1XlNFZh@vger.kernel.org
X-Gm-Message-State: AB4q+uFegdnG7f5CDuCVMTPmw3hA5W8eNBex8MGuXhQTz8NJ4rCrwInD
	fc0x3xY2jDn8xkh8zUmlxP/ecSySPAR5sJlzuGxfoQP8IQkHgbB6gtzhkuIWt2Oj+74=
X-Gm-Gg: AZFdTZeA38kBhP2/yk62U0z/p9Tfj37/p3G19hyRfuMt5eBmuGmj0/pRvhx1WciIUuH
	gCgIK6oO3IiR+3qOD25iZXerh08nHwmZCYZd36kgq1Dc+qD9y99gHsjN4yvYMoCNyEyYrNqh1dA
	swVRYkoCd8bL4gFpF2psz58FlCycTJCLUznmwAyj+W4AJWXbH53XSb1eXR0lAZAhzpl7Saq/2KB
	L8E4Tt7QidvvyTi85bcN+u21imMyId2LrrPxjbjkqKdefTvPhku4Uzw313E8cjNKrDs1uQ/kDhU
	pGwaYkBkVGBkfQOzfC2dNd5CSkrZHvIQlyifayHwLl/bMAZWPJEa2n0hPjj7Okcb22kD8OsKL7h
	bDMBNNam8fBOWEiLOIPGHoiRhvvlD7ut6Y6mcC7CZswiSJupL0GtVtlT68XKdqHJ3OztEwfNhB/
	VZBNQrdpzvfJIUrXVElvnH2voeNNxxUh8R1lapln1lo5eCoe3ijCN8qJZV022vu/IPiausyz6s+
	Q7AjRAytbc2rsRwn5nTbLLXSYmKE2MLa9MKGFoluV2Olh76sO4RzQVzZGnzP3Q46is68iBbrCmw
	M8Oi54aTmCU3WI0bCfwHsXi9AdnSfyi4aUPnUxMmTltfwX6I3A==
X-Received: by 2002:a05:6000:2304:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4e04940b60cmr11070514f8f.25.1796913575314;
        Thu, 10 Dec 2026 06:39:35 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:35 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 00/14] ASoC: qcom: lpass-cpu: fix issues
 introduced/reported by adding sm8650 lpass-cpu
Date: Thu, 10 Dec 2026 15:39:23 +0100
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJu5GmsC/yXMQQqDMBBA0avIrDuQBBtqryJdxMlUp1gNGZWCe
 Pemdvn48HdQzsIK92qHzJuozFOBvVRAQ5h6RonF4Izz1lmDy5yEUN83fzU4pqCKlFZ8yocVYwj
 GchNrTx7KImU+Qzm0j7917V5My+8Jx/EF3bx3iIAAAAA=
X-Change-ID: 20261210-topic-sm8650-lpass-cpu-fixes-daa01e9d46c6
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2628;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Idf/8dusdZq+ZM9hRIXfEN8nXCbXR4iII6rLFchQe2I=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmg+3YsLIOldnKJl/TRzTCrlbvWkhMuglUiFtpZ
 OtZS4QuJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oAAKCRB33NvayMhJ0RwlD/
 4uD+Jf8P4nVTvGYCdmygL6L1ujSGcAnC5ihvw87zWi/eGDBRxae/VO1LBunv1bEGI47c6HX4PXEYMf
 X4t8xVlyuIQeqOhJc0d4/CxRvMNIZRu94XDT0FRzCnt6czNoK1Ba1U7Lh8GD2Zi6R1cbTLsehX5Ksw
 6ESH+29x07W5mzqvKnUrbaTGvg+Eb/5+SV5+FLvrbbrmJEajo8cczCu0YxoV3ypAJ024tqHz+Lf8tZ
 T7JS0MnDYJ5RWzCmoTjGDbiwxn/54D6Iv0Lp4N4TklPKfb7Eya5ppgQOyFqIEJWb+2mnp1wxW4/tbV
 CMcArxMdh0ySOSUlEp9R52BOt4tZUgH+E87A5nsUz9EkZYzsSxOMUtjoJFzMqPWdo0XRDCAEtlZP/G
 ECwfQgVn9uTBtVGliQMrT8GyyBB4lpucVWi/pF+koI/pQFtW/C09NCKE9ArRB7rdIglp15PRgA3XyK
 hHGWHvfnN1fnGiI71JU1y+gdcXasdSHeZpG0JumlMVfWptSTJk76CPrquW2+mQVUqHRgVX/KlxxsQ3
 AmqLtKhdcs5Nwz/yfWyosTWkNA9B1FpCE8LZooQogL9w1gYHAVab/TxEgcPjfvaG3dw1NNmJdjys/e
 bdasM+zuJNg9j9SlsJY9zMjrQNTnQtlR5hP8Sb/I7T3lG7zrMlRaIl3HmoOg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset fix issues introduced and reported with [1].

First the Shrika addition broken the lpass-cpu usage with
the sc8280xp card, but since Shrika QAIF uses the same DAI
indexes as the DSP but is also a DSP bypass, the lpass-cpu
detection broke. This adds a lpass-cpu specific path
and also fixes the Jack removal reported by Sashiko.

For the lpass-cpu, it fixes all the issues reported by
Sashiko, including checking return valus when mapping
and setting memory clocks, race condition in IRQ handling,
LPM meory allocation race, probe order and bindings
regression for sc7280.

[1] https://lore.kernel.org/all/20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org/

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Neil Armstrong (14):
      ASoC: qcom: identify lpass-cpu links by their cpu dai component
      ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit
      ASoC: qcom: sc8280xp: cleanup the WCD headset jack on lpass-cpu links exit
      ASoC: qcom: sc8280xp: fix the lpass-cpu links handling
      ASoC: dt-bindings: qcom,lpass-tx-macro: restore the sc7280 clocks constraint
      ASoC: qcom: lpass: only map the RXTX & VA LPAIFs when used
      ASoC: qcom: lpass-platform: check the LPM regions size when allocating
      ASoC: qcom: lpass-cdc-dma: use the common codec_mem clock rate define
      ASoC: qcom: lpass-cdc-dma: check the codec_mem clock enable in startup
      ASoC: qcom: lpass-cpu: name the codec DMA regmaps
      ASoC: qcom: lpass-platform: fix the interrupt handlers race with close
      ASoC: qcom: lpass-platform: restore the codec DMA registers on resume
      ASoC: qcom: lpass-platform: fix the LPM buffers mapping lifetime
      ASoC: qcom: lpass-cpu: register the platform before the cpu dais

 .../bindings/sound/qcom,lpass-tx-macro.yaml        |   3 +
 sound/soc/qcom/common.c                            |  28 +-
 sound/soc/qcom/common.h                            |  12 +-
 sound/soc/qcom/lpass-cdc-dma.c                     |  78 +++---
 sound/soc/qcom/lpass-cpu.c                         |  71 +++--
 sound/soc/qcom/lpass-platform.c                    | 296 +++++++++++++++------
 sound/soc/qcom/lpass.h                             |   1 +
 sound/soc/qcom/sc8280xp.c                          |  39 ++-
 sound/soc/qcom/sdw.c                               |   3 +-
 9 files changed, 365 insertions(+), 166 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-topic-sm8650-lpass-cpu-fixes-daa01e9d46c6

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

