Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073101;
	b=zN8hqI0VovFokg/qgurC+MXEyxSIoMa1cwC/gKpBCl+2fPAN5pMMSdS03evMawNygKL4
	 WLq7/KuEFBgwbCRdNdxT9skJIgsA8HmSTLhVRU04Ai9cc8mIj0c6NHCPokdyMba4cFtW4
	 9PTrQuKBwUP7ipDZdYB+VTBXrPSOnqlkrOZiQnXRBMXPoyxJeF0Veg6nXEVfIfIHT1yeS
	 Cv2kdr9261RXCaICiMVH2dReFasMG8FfnUbd1bizCrXeoVid6q1RuJqVRk0IQxGoyGGCA
	 M2msMgIPqn+IVY3vmafEuEy1852Hief3iTBdwK63BTSKIjk/fqDS2aUDbyjfA/8zvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q2WetvhXLq3ZaVmzYrTc08fftyRL6s07kLtDdpRkeZY=;
	b=ky3TLqx53BvwAz9T1DD4g23vAfleTDNSdBxoRuP+UsPZDeNMTD0a4S9MH3UGtlahPmtI
	 8mr/iRkHTjbdY6PAZwdbiIlAnzj2XHd7PwJMI3tqW3kUMmgBCCU/g3PX2KkgmbPkjqpcz
	 M4792yG1gCIv6UXEqclEH5hEZVuVJzgyw/Jd/Rd9koeh5E389Ar5Jn2y/ULvx2jbwx1pB
	 lvPQB42MHk+DR+2GuOexEMf6YGNj5zolhfp8jum89VsgZabBTJk8aHocSTdjfcZX8QP3m
	 7o4I9TRiNofBSPqbvXsc6/0AvJx1zE8Ki4JACN7niilFq2HFTliIWGBoKn0JK6CqdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttbpqWoA;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD2B606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD2B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttbpqWoA
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14f644f55so759314a12.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073101; x=1797677901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2WetvhXLq3ZaVmzYrTc08fftyRL6s07kLtDdpRkeZY=;
        b=ttbpqWoAtw41AnEPEvP27yUusCvNXrGZuGO8i+vY/vKetU+3Ef/haelUOcZhm/cSNk
         KO3rFdZ1d5wvlqVHqQ7hZuISpY6nqHxHP6HpQt9wcrCcQ2hhfhtlD6hyrbBl6SvP5Jwv
         wBV1aECV0T27mRI98l8rye6rWjjYMo+D9f/F8BF7E4jEhcLD6kiAxsFR+wSPos6GKwTk
         12zB/XpHvzM4XTZOi2vH6cHVa5q1jNYbdVldqX6lScFA7DT5gWPCZxBAZeEJ0ZdOyAXD
         djRELBD3E8ltsnCENmo/9Uxk23AEwGY7nReecA1lZLrhqH+p1Jt14M06+xrMI1zSuE62
         coVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073101; x=1797677901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2WetvhXLq3ZaVmzYrTc08fftyRL6s07kLtDdpRkeZY=;
        b=IU5K8gcs9wXpijWszcrPRczbrsCfpz6hym7cRkYzFtmAHJux+zVJBcPGsm/ivoAAp0
         E3ZBtBWpNdj9YjLn2dyZPNFj2fnQJYaSKZQnf7vhXA8ZOV4OjTkoaQkqPTaCZ8Y1ZjYa
         Omue5/yE6ATThAj6an3UwO4Isgo/44HJY2YGJ0HZDoKrE0Jd/Lz0juPenJX0GGIkPe5K
         TU8+x4Clio5Nbs+3U4mk9legOpRjO/uiUuTFl4M880m9vSOG/bJ7dDjIqpBbHpSfQoEB
         WCfvgBLqgeMdhv/Bx5kKLJn57pwmitgwdFzlwN/XzDq4kIqve1Inn4aLQvWqqug6dM52
         KB/g==
X-Forwarded-Encrypted: i=1; AL+hErFqV0DZ5n4zYnZ+vHwWc6jG8/lATvx6zfvtl2KboADwUiO55G7XJzKkqUjKwpc4G6CPgQDE68Oiccv1ZX/V@vger.kernel.org
X-Gm-Message-State: APuU4Z9DHE5DXA6XSyuYC4YwUC7nIU6fcs7ezTwAsDt/rbhr3nu+iJwb
	fhDImUrMwwKr9gb+rcc//Rvms6PtoZvQtMa/qR1yJqkpxXKJsb0PxDyD
X-Gm-Gg: AZFdTZc6S/QBNDTEiNqjeGQ7V9AAsxvqRVLcFI/2cUXVvx/FYEIzntUD6/U+rNXmcvt
	mUJZH7ODMb1Wgtxp1k2EgP+5O85NqJMmaAj39CC8nH0crfdz9lyhRZnZVDNWzVDgow3oJWitS7o
	QrlY7w/+3S8fS4lE2vRs4jQyWGUSYdO4DZ/qs2KMDg/XPhjOMEwBXTW2H46imTgYiBLdExE0wI+
	l8Jxto0bQoldoV5j/s2jOyBZqGEFHCp/Cq2VZjHBAnr4sNbd1vW2eUvRv35tUHf5Xe8+hOVWUct
	Qv74pHOr8+HqPVUDxkE+omyl7OYVzyh9w4dnAA0af58MQVCJd36zAPZumXv1pQY9iKIkW67GfBo
	bXq2o9beTgn3rT1oCLZAwafV57fDmlG+7uSo2DOqYrj/1h+gIbnfmB3LWc5sVfvgdiwsPN6/kLv
	dioEvS2qvfjfRPFj3C18W04Xkbbe+fpCI9+dzmn7yXISt6EPysCcn77YjJvKd/KBkLqwQpk1ftm
	V6NqnxZ8azKEkuhmA44wergx1BetxRK04FcHmA0hh2k7s1/pCWRtwaN+u9pEPeWChx+EqUSIu9q
	AX55NsAacHK8JbHJtgPDz89NH24oHPfkMnacf6T3Stw5qmN9kjkudI7qBAfTYmIoBgH8DwVR43v
	Ua2ANC3gm5vJnZw5iT47pANLnkcEWucMGtRke2Jtu+V1+b6w=
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr515544637.24.1797073100529;
        Sat, 12 Dec 2026 02:58:20 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1aee95089sm30115a12.9.2026.12.12.02.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:58:20 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	dragon@radxa.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map
Date: Sat, 12 Dec 2026 20:58:11 +1000
Message-ID: <20261212105811.3763110-1-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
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

Hi Xilin,

On 11/12/2026 00:05, Xilin Wu wrote:
> +		video_mem: video@8fe00000 {
> +			reg = <0x0 0x8fe00000 0x0 0x500000>;
>  			no-map;
>  		};

Thanks very much for this series. I applied patches 3, 4, 6, 7 and 10
to 7.3 and booted a Q6A with firmware 260916. HDMI and USB 3.0 at
5 Gbps work well.

The video region is too small for the Gen2 firmware. On sc7280, Iris
loads qcom/vpu/vpu20_p1_gen2_s6.mbn first, and only falls back to
vpu20_p1.mbn when the Gen2 file is missing. linux-firmware has both
files. The Gen2 image needs 7 MiB, so with 5 MiB here
iris_load_fw_to_memory() returns -EINVAL.

The firmware device tree has the video region at 0x85b00000 with size
0x700000. I used that instead, before adsp_mem to keep the address
order:

		video_mem: video@85b00000 {
			reg = <0x0 0x85b00000 0x0 0x700000>;
			no-map;
		};

With that change all the reserved-memory regions match the firmware
device tree, and Iris decodes H.264 with the Gen2 firmware. Could you
use this region in v3?

Cheers,
Kel
