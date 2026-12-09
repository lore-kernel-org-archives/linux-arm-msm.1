Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854067;
	b=LYFNkWDNGnBxC5uCs61n6xrbjIGfj9C/i9X7QhNwOsSepXRnJW24ehlDTgu4Ehx/T6VB
	 HPuNtu1ERDAzQc1pOew0OPtNeD2MePJi8mHROS3qXel/bLzNeAIzhtMlHXLUqAotLFe+F
	 s6CUIRQBQQAqKzMkCFK8Q0AforqEJ2lqpaJC/t5a53ftP028o+N0ZblU2wpVi9kZarNND
	 FmLyfTdIyjc6B9/G1vKDWTBlrUj07+D0vAgKURha9MGWvjG44lYrQb5EIoc+7DVQSyWfI
	 8PNbNbtrXYwu3OwhLmqNeapwb4hYJFoX9M8teiomfCW52IWvq0y/Trxa3IL9HkkkTnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
	b=zmqykrCPYUrVqigs9B9wgYYehCZaAxMTVhFdI0H99BDT91pawA/XnXjsp9dpeMfk7oQh
	 3leT4dJE/7sZAqlD69vdjdFwAjAdQddfltOtQgyaRt8BzYQD2FI4/XKEAJNZNqOvpq3ld
	 UEHGhNc/1nmkTF58ZQSjhxhuvYpzra7e7p4UZhjAZ0TxmsB3kIKempklMycpEQ3p8Fz05
	 DSSABmgSt1c0imgSBlcrEFySAxyaFc+JJqQihlbvQUiYbN7SsWwoXXp71Ow1E7N8T6LtV
	 PuIbOicp/Y1taDKgZSBRDRjdZmsvTuZVslRNez8IAkzh3CQlGpyB/MEZQK7E9RKhNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF36rYME;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BE1606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BE1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF36rYME
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c559930c761so3138166b.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854066; x=1797458866; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
        b=eF36rYMEoO0GeXJyGSA+3RyGEJrW2WdFBZR4xk47/VzUq6BCgTy5grL8Ipp0+4IbDM
         QVlAFGtivSB26aRlTTVNEC64dfg+TSvd0BeDLFui+E3wVKZ3PR4i4Ty+DHRh5iUq/MAv
         ZAKJQNFitAPwNQD8T7YLtPZDeq2m3huOG5z1Xkha95zMRxG2Y0iVDNl/ladTk3Z8vGfZ
         lWqn9qbNCb71tP1NaSJzX7VBC7HL+36lq51+7TJDl0pO472YV6EZatVa3Kl0BAX7eXKN
         2CVS6R7w+LiwZnLnxObzOh77Hm8xWCY5Mp0XPzpT4j/bs/jP4eH0UIBvF9U9wJuPAXhX
         lkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854066; x=1797458866;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
        b=NjS7HpjkRN87JcSpvjdBK0U3uts4t+8iuK0CRPtVQEmRjsD16FXLDOsmH12gUTZsIJ
         fcmn4LTdxO/FxvjEQ8hFLBFHWivIWm2TnNXiRe9uDYk8a+w+ZB9DTdSnLGfCQuxY5eii
         THQf7ndb1bFg29SPAPWQV2sa9cYlpdxdXpKCsab8p8Xl7MawemB+cVXZDe7dNfwJXGgY
         dBEfei6iGQmUuelEhMlC/92rpe0XlqsP6jh50E8csxuSrR1Ex8KWbfA4597dejhGXKvX
         tjrmuKS7MNLcyj/4sFR8SBmGkNhrB2Ak+uX40IJowkCnUH9/wY1YaG7nTOMlhfp7UvX7
         oAUw==
X-Gm-Message-State: AB4q+uHFs3TSaW2vF0sEVs/Kn+phOeZFw9BG3gEc9do+fvemzJyBwlpH
	PadwEkoTdbwOBW0Re2UGskqxh3AIcognlJU+qSUGfTTJpkWBj8fhdR/T
X-Gm-Gg: AZFdTZe/yOTmGPoRO8rpN/TAEzSrotWlNKKf1k1hwYBwVPBr6+Jr98smkEGu8Y6DQcf
	6YTPrcWK8mqD0QHPoneGEMBjCRz6FyhXjkGIdV3vE7LfFf5OFTEaHiVbhHwM5JJL7HVe5gONGaT
	7Fmd/oSYCjJxlRWcWUiIcsRD8GuGyJRzxPEw+aLJTpqv6TZSkQqMsaXuJbt/y+uiHBfjvJ5v4SP
	EshVlOofb1x8JeI/X5j+8x9U/y1z7El88sjOmrokoTE5DQyAVNuZyb6Um9ADGgLlRfQigDpcQUQ
	VyXKWXUjcRgQQd9KPoQQBWVGHugJEgXbuQfZpAeTialv+W+8t3ItTirTBrEO3lWw7WBoyCDb5ur
	WPDktx3v9PGLXOPy/MNjtvRCWz1wNZi7rgT1+60p2RknbDAxiTzR9YNiHqAN3UXzCZorGoaSe9d
	muLC1MKC53zPxQrlnzFYNCmysj1quVsk2CLuTcH1mby3Suii3XN3aSa2QXUmn5H7sSz1NNaJu+z
	Hdp3Juqh8ENlZmtPL8m25by3RvSoRIucqRqmVz6YLiUlJwOk66GYa/Zw0fxNn8/ayQyR1pSgFvX
	MP9Jo0PKtWo11qDhPeoqwY6KW+3t6KYpxLkxCGLhzA8=
X-Received: by 2002:a17:906:55d1:b0:c55:8c17:3781 with SMTP id a640c23a62f3a-c5595a976d3mr248543666b.2.1796854065774;
        Wed, 09 Dec 2026 14:07:45 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:45 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:37 +0200
Subject: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

Mark SC7180 as non-secure so user can run arbitrary programs in
non-secure contexts on it.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index edb5575976c6..81aa0edf9dd2 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -4026,6 +4026,7 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;
 

-- 
2.56.1

