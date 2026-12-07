Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648042;
	b=BRRFYGcMc1WTsda5mlG8Ciefj8XZ6Z9xvaH9Qlm24R/h8jhoZKFR439/D25C3DriEoAa
	 eUE6ayx0bBBWcUSpZvhBClnxaxUZuXlKsEfzSXg4n+EmCKo7k8B/R6Zmjz1CqCBrYKHEs
	 o6u0uhn/UlfHHr+1dxH8KzU1RuhANoN/v3085qhrGU9Z/2phkk/ndCBQPhCDqgzAcKmlF
	 y1oTgoN4JA2q0pQiJ1PJIWuNcgUKRioiG+pLBFsom8a7MQHs+qZ5P8WGcIs7nkiCFsl8p
	 uqBiwh7TleowCcBFMxQ+hUhRL/vtvEUcmlDAvzgFxxhpSuGxQy0qS1EChg6RGuvrbSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
	b=f9WconAasphFzgj8GkV7YEc8fDTAantdtkxege6kufeIIokwsY8M5cklObbEEg5hv/iq
	 xPqY91Ca8CgzXGYPC1tP0zKagIwIpws7V0zXTsfJTacSOFxctr/oV7YMwGiJk3e1OGqie
	 Eev/i9/7H682h0RI3F/DZlTABjVMG4rtVcEy6mnnWU0IBNqxYXqqziFgGWg/n2WBXUGAc
	 VSHUB3uP46UYtraaL3uDkL/tmYo8AqUhcpGMXzX6zYJbk35PpTijXWTsmdV2UIw0iL5C1
	 AbmcgVVIBRbAA8SIYmGn6MzreLm+M1VHL8j2iyt673LFaQwiHY17PlSNp0rTvvdLTww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uySjnVv/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACBD606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACBD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uySjnVv/
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c37939f91fso2309125e87.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:54:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796648040; cv=none;
        d=google.com; s=arc-20260327;
        b=kmN+hfRNRwC4knlI5seCGA0znoOjw9EurrQ/sf9NI55k4Cw2em/m0+P1/eOQY3ncoO
         6pPIc5l/FL205OnwtU777in5kD/2M/tPJeK3l8ZEZNe/xdnahR75Gp3gvLEfljbRwSYI
         RM1ipFTlOxpb18SNqUIhlh6oQYnBAHWglKi23Dg8q02Qxr7vsTtWrO16btB93902sCtZ
         IZxhFCFQaMvDC8HXNs1tcxMn1L/nwFk2XWjsq32Tb4shir1ax155i0ZTkCzyOFhLF4zl
         mluKcO3qxUxYuOnUYFRsuK4J+W9egTNfYhM5W4RDHtFfd3YE33pT0ta27+eceyMPUxVu
         XJsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
        fh=n+KjZYhbgXA4de3xK9fgQW4Q4Don2Z73yLJmCkGta/Y=;
        b=lWdrmpO8qoDo2eva2OX+Q/e53uREYa6SEH6IriojSXGhGxndOP7pMWmdyb2LwzG+8A
         3EO2AQHiELp5QD2y8CqDqsacZR3mfr0ux4kH9qTdlkCkJ4WSo0keAxHI3YnlCGuMb9hA
         pNrWroFrBD0vh3VWYDuQYVP95JtQZceIJRAMnDusX8mcijodJtOk8s4y06ZHY4vHCxOW
         QSpjAnXojj21/pHvB2dSfsK6R15f8iaZl5lS6eSdTkmbdEBuXU/zJdR7l4Oh/evs5HPG
         BkoDYBvI1T/+z84y0V6M/YVENmVn++jsnq2BMLwecwKWlxHfMrv6DomCnWaJ+7CJT5y6
         rpqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648040; x=1797252840; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
        b=uySjnVv/xYO5jfLE4xF3EWSGyFnuG/uuouKq9kgAiUUG+udjyUruFv6YqCox+Drgvk
         Y1J9ldEO3uRaJg43f2K89u2728jqzMGA+/JF2CKo2VyrZnMkvhlwuMO1XacFH29sBkEN
         jM6FkbFPNU7fbCeqETvAPUH7Eqz5T7gXgQHJ+Iq9oEtgPf3s2YTR7r5iE8EgVpjIUBkr
         JcTnP0cY2//+vVz4sGV48CYk/aHZhE1llQjsn8FEdIr7thYHcqzp4Q0H8jaUb5fVig5q
         ifNIl9ZVnOBhhY52gpZ4uoH8Ym48Xx7BfmIIGr8o0oxyt23JwXAnBpHZ5NfMiIYDjdzy
         vrwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648040; x=1797252840;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
        b=eYMPL7a9EeywK+ut89Xh/r8muRqr3/V0SXFpS7qOpoCIwQXy/DMoWDQMhoCOhneS5H
         nAhKR2c/0J4bYrPTUw/sP5W8cF4EeKTZLVP63DI1Q5aS7pnZOpMocdvR9i/OIho/4zm1
         yjmDUoC30vFRL/MznIEcAYKqvL4klnIxfJCqFXWKJrbM+nHCGdphQ+RRjeRMwmr93mC8
         qZL/EfIPnij8L1eC8RxZv9bjleyeMPNGpH3MVeq5GHh44aDi6nkkG6rIDmytqBOVLfRz
         IxlPdN92wuYnSyIBU6VHRXifUTY8V+tah9HlJDCS88bJWcF8NPcD2eap89T4Z28SvyWe
         NjKA==
X-Forwarded-Encrypted: i=1; AL+hErGhje9mIbRrwzZiTHwzHmqUCGC3j8hfZluvQh44nqaUlFH7lmUFIop9jaIbIw/HKgVkI5yAWmhiTLJzSBYF@vger.kernel.org
X-Gm-Message-State: AB4q+uHwJa/E+VUYIn87ndgAlQ8ZzXKySdz5Uf3HXlPb2TZRz3urpKi9
	E92LTCM3kQacUDJOG92jBGXu2REKsHgtDlRJT+qVIO4rdxQ9YDrbxC7KR8LQKj9s18l/L7VOwYR
	aM15UmGc+EMJmGjNXv+cG6Dr/zv/qbrs=
X-Gm-Gg: AZFdTZeibysnyCSgIE156M32XYVY2ZMbVXUimAWEMIADh01XFNS9k4PvH7199ahZk4p
	E5YrfWiDdW49kqDzyioKbwhVrIY/VDX/FGlVMhs+a25aAGgWy+YdLjbY8ybPs9Dz464Jn7xRNxv
	N+KXVpgbbV4446FtcPj/CXtYp3VLE8vSzXhRIXH6/mZBfdttNN3Qyk5Ngnbc5P9DTvPV/WmeNh5
	YU6GLSEZWIJB1o9K8fheOSkmT7dYbNXLlKNN70CbBGY1Wf7i19C1bfY6bglSfvGueB+k4FgBCpU
	YU0WzAUgUfwSFUcix0Vm42jJ3rxKAPPeTuRMuJErFy4+VqDWhOJF1eVRsOETXVTd27mD3WkWcb8
	iqN5+069czEmNwDlCnFOGh0WueAFoN8o5pd92BbA=
X-Received: by 2002:a05:6512:6d1:b0:5c3:a2dc:1728 with SMTP id
 2adb3069b0e04-5c3a2dc197dmr403957e87.17.1796648040044; Mon, 07 Dec 2026
 04:54:00 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
 <20261203-sdm630-slimbus-v1-1-deea19192b3e@gmail.com> <179662836550.586375.6380650501100407104.b4-reply@b4>
In-Reply-To: <179662836550.586375.6380650501100407104.b4-reply@b4>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Mon, 7 Dec 2026 09:53:22 -0300
X-Gm-Features: Aa3M54pM2s7UZ3uw_ozGVAF3Q6ltdT-htTewdIMTKnpJlNv96qkqhthCLd0bTwM
Message-ID: <CANxzQdF1G=riZR2i0pYSxCq1_9Ln_DV6agYBoOuwEwEC6HzX4A@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: slimbus: qcom,slim-ngd: Add the SDM630's controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Martin Botka <martin.botka@somainline.org>, Alexey Minnekhanov <alexeymin@minlexx.ru>, 
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-07 08:26 +0100, Krzysztof Kozlowski wrote:
> On 2026-12-03 23:01 -0300, Fabricio Akio wrote:
> > +      - items:
> > +          - const: qcom,slim-ngd-v2.0.0 # for SDM630
>
> Not really needed. We do not document each version. Optionally we could
> switch to SoC based compatibles.

Understood, I will drop the version. In v2 the SDM630's controller gets
a SoC-specific compatible, with the existing one as the fallback:

  compatible = "qcom,sdm630-slim-ngd", "qcom,slim-ngd-v2.1.0";

Thanks,
Fabricio
