Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826990;
	b=a4G0awSNa6L/dklf9j9JOkEh+MzrBQa9Rlemi/TWfrN3Z092WtTfhU3PFulznQxMA+lx
	 P1ksP8YbUWU7uR3lRkRmU43dX0ZLpEYr5odTGTPOl7+hVceYpGF+sg5mpsYBAiy1n1F3O
	 s6sHdt6Plz8sdu8yuGf7gpvH0Cv/nv5496eyxj7q/GWQ8D4tFas5oAYeKU30mDLPJkXRm
	 lt47bENRiLuyBSPeUI5mt1FClqzE8KQSMNbPStcj9JQlIhKXGItRDmOV712XOG8r4HHv/
	 fphX3epW/AElOTbaM+AixpCuwvoj1Gz8jNpS4RRX98M2f35AxKR+/h5sc4VvAFkk5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
	b=e+m9DI5UxM+594BDf4kwRVDD7WEm6LXI7wLlx5gRpObNhCzK4TETXvHZdVmlI6zjX6is
	 HidlaTF9ZFUUXfOEDqW4+GZ0InGvfDK2H4ZmQ8IzwuQeuYVNniSI71UK1D/nHO6WcVf3s
	 RTO0Ugapm64Wy73GAKJkdekCFd2Ta0Fr4YyagnS6cSnztGsjQS3BsH2NXfbVPnqUFyAJK
	 JEHVLyUwpNlJuIjKUDGjVqa2yIRnZL9JQpNoq0iVNgZ/GCpfMia8zwq+soPwtw1Kk19AR
	 epb7ZlEnajq0WDq8LGjbgJvM0G5e598jvqzKjPChRZcxBSbNbBBbwYAqYfhaQACgiDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="swQE/qrw";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DD3606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DD3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swQE/qrw
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so8074458eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=swQE/qrw0EOXUStq30ePXzwrGVl+ylcF6qkUXXuMtEZUf69mjGlxpE5/DwGyAcTFMG
         qrXu1HjOtrmuSOSwoSQvPnDU34RjcD3jq8HBunJ2lG3+nlPiEteRfCeeQUj8nrynsWqv
         4eOwyHDK3+2KgKtlWcStwb8JfWFudym41obuaW9lEBV0FilmoNxoVz3UG3c/KRGG6et+
         pxhu1HHuJFnLW5t6eTo+q/CWZxurAM1oJ62lohmH6ajniC2cnq8/narFNnW3VRwhKIhm
         CNjcxp+xZIn4Y/O3C2nZNK991NaPIA4q/wnm2ixkbcae6THZWkXkRUO3fR7uW+4wkATA
         eTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=LnNkNxliX+bNc09y1GLW41lU6tozcpInBfxdI6suyZQ6Qqu7dZ0agNat29dWSZ0T/4
         2CXmgHCmxdTzNOC7pXRNcp50YhWhHza932X+lo+J5B3gRgguR9N9/sM5SdpmVvK3EUtt
         MLbZjb1MmoBPSHG+NpG5HOxfVfrFHN0/5LzzDehzQ+mx9ktSVDCcKthD18U0ZVT0GbJR
         6DB3J3eLK6H5Yw22+Bm+P1i7mFLVOg39BPlpXJ8QFCK8yZYtY4VOgDk4vyW1gdxU3bPl
         H1Y4aYvZihVtD0al/wZFG/dfMDSgvoqc4HGn7xJzWEKBzGJ5lURwhcI7aquuFdQs66C0
         E2Mw==
X-Forwarded-Encrypted: i=1; AL+hErEa5khpd8OJYFvzC1VUVciopOiep3DawSRYUkK7sasBTlw1iTSXIP1ecnSSdAAb66vKYWRJP1Nx7XEECHN+@vger.kernel.org
X-Gm-Message-State: AB4q+uExu/etgeBiIsrkPv91Ymb+WpQUyYpJLIjmB3UQm7/OHTihX/FO
	LpS3fcJthn9jA8+pM86aU4qegeZdokU6oifbeX6M3TTk5/gj9okxHqT88CRvGVwG8CQ=
X-Gm-Gg: AZFdTZffUYTryf8rO2APC87TlcHdIMnk5siS7fAz2nLO5f3BBY2+2/FVPCHvXeBgGX/
	+X2h8PFUCF7imQKjEVpuSaIXjG54WuN5fHZuJh3beXoAEV7O3JfEYkHGvdnuqYj2IkXve5MjPBG
	2hz92gqFa1xf0l4r2rkMB+daXy5BcXYxyRVlioAahq5R+2llvjUEeDB/lj79e/1IauhREhJSWWK
	V8lWn8c+StsXZB4PNASzXLdljZ24XxMIbo4qgJDRxG8aAxoad3uvr0hBWjOzFiKcrGJOZDLpnCk
	zNwDvppzZKZMaXSaLdUM9j9i+Ryd8CnoRlPKYk04LqPc3iJKBWn9icsmiaFXWAyC7eI79or3r4o
	A2XKEurlf1z7fCJT8W6Pcm+d4R/NjXs4xxKsq/eYBTuqtFMUKBgALR2MgJwTxtW58UvPark7XBs
	JkmnZr7Lv1IfVCekebvYASWND1Ei33JZmWCXqwumQz8yMJFagoutJg1PA9Asyub7vSuCS1yUNbB
	P5h+JZXHzVqEDnB9AtiURlzf8/6P5JXrAVf3sZJrXLvnKMvTz+SCRTED5fLf+4t9OEqErmDaMUe
	jsZIaJ5jfTetyjYkcaKz1NQf/VspIB4oK1SMydlT2HyzHqA1bA0=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
