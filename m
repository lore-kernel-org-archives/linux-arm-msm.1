Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535155;
	b=MvvPY87YMs2qJSbbZHdc4+AxMFbJ9cGPxTeiwPaaxQwAKznu5W6W9GyxrvGFawsh/pzi
	 hGvAvEKTLFpuc/RZ2/smcJrzj9PtfvV27hIUGE4X9BXAKNlrATf0rJa3s0qS0trzDg0LJ
	 OtDAFXjmcJHjoECpoJN7oXc9JdodyrQt5wXSjYZUi34BRP8f8JxYSYx3KJXRZhm6uhD7a
	 6PSyD0sJNOZXszM72MEQFT7qHUVxxQmEUJzMylciurmZFiirQvJLIwvZnFbCIpK9TJwYt
	 FzIK33jMbBmEjf54FlXErih1gXUOOmu1901ffHkUyIGdB52ex7xVRN9QMiRZ2NGk/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
	b=ETmHe3NZFdnwVYMeqLywpC4kP1g8wD2nNTk7ubTwbckc4QkSTPD3cxY7q4RKtbfyz6Jz
	 JWhUXc6yTo11A57c6nlTU2nv3W3tuZYL/X6MNv5xGOZBABvxcwoKrPdoBHFVNriujpPpP
	 6oYl3LMxzdXGRqUadaE3aPE3yXyz50xc1eAHgAzgwyM+4cgkNDcjhy0wK9/MIVFc0Fy9/
	 1TgJnDqcThLElpMHc49CJiQBsiCfGxNSmwDigpTvakkTJkF9pN32eS1HlbHv+vMOt9eD2
	 4rou1viHGUYO8Pb6c33/NYFLNEAQtE6NjgmHNNmH2NOttGxJVhz2hqLwtpctX71jLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3yQ8y2e;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F01606A322
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 05:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F01606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3yQ8y2e
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04fab527eso21430225ad.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 21:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535154; x=1797139954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
        b=i3yQ8y2eBue8u7tnBZQXfttmWVHN4xNUgX765GiKnQzdK2PCivsayIwBAB+t5sAa6C
         G27MbG6wqNwltWYzv2HGwhx01qkFLUoj5AaS7VFnaTBJ4RXEoUKYqusJNH5MzPFf+6eH
         0qG9n4/qrWYROg8Jz16qgBQBt8Ecu4EKT6FMrGi9GF7JchCbQWzGxl/Qq2+ktKWXHpot
         X151wkd+UnixdGrQzNb22GzF4lXG5nmfKICLBlYiAEzJhnitbR9TIZO/9gP+qaDarcRF
         Rz9y5GXBzmpfYJRGubckKVBugyn29lo0aemI62XU/26FKFBehDr4yf7aG0FIDLn302v9
         9cSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535154; x=1797139954;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
        b=jnmWdixxpA8d5ZFBsVBEqGgGMgUn7a/EV8WCINqaO6GpXc7Ent4HcJc4NsxxWX1hRg
         pASILpytpUBwV3WonMyDfczNtG3CgP5aUnDsg1v87OaqJVJ+1BoxkXozmr/zJ1Y8LNXV
         yhU/GrDvCMTcT4+WyWlsrFa5rw2/8GuJvOgESGO5Q0QhvZJyRiSjDJjjiGnOCfh/5d8u
         enbMEKrGV76L9hiJoxhDqkPMyhSLq5/RnrT9RWFrgrND+HPgYfDpDkckHcIEvNAHfeIr
         weWdMTiKpDrXCjm4s0b0e2+oWNbfj6ACgsbcgSlQrstIDpj6i/mZDcyabkHXt5X+UfBR
         oglw==
X-Forwarded-Encrypted: i=1; AL+hErFPlWJHXY/yT2E5pwIURAdY+6PlguPs1tbFuyymEq8v04WwaoPx9ThwwnFp+7HsAKRkr1WZr8wiom3GZSfV@vger.kernel.org
X-Gm-Message-State: AB4q+uFCrYbci8wR+XjLYgvxfKnMXkrrGiF6DWq41TqS7yls+r4CvFBH
	h8XomGYVheOSf++a3V1zAZV8OpVWFWet2f6S/tMgWhczlYEGRdlvfqa1
X-Gm-Gg: AZFdTZcWD9z8f0Fv/8sL9EIBwMoaAWOnWajrP1h3AQKlzkVr4wx8li7CwCur/3YhCcR
	5f2TAJFby/6HDoeEJhl71OCXM+CSN57DeUHtzpq3KIxwF18OJmdg/2LC6nrjXtVIE1c0crG3916
	0iqlQeN+XwOyyxdQmkZmZD+gv6jUL801o1FwmQEYZD2NcpNcbBz3V6NMkKR9NBxRq9zPqUTq6cx
	eU8nMvGOLtX05Bxl6nD1W8vl8/PQAzNkl4OlBMF7iDxm4g1VEEixzfKE5IhUj8uAZuylxSi6Vk/
	5IF7Gfw3nAnxPPUziBMxxhqNIYY3DNfTdJFUo91UovK0XN4sy569k6AhrJVWisjD0qGPY9cLnw0
	QXqMJIXk7RwxGNSdxVL35gNzysDZlYXz0bHJRonvcRuw4dsrQ37z0W8vOzvPXI2b3L1+YjGSiHz
	kgvBA7KCjTr0TCQprBjNnAQ8522xdys9tsn7oSkiGxeyvnHwmRhnydonpEDdVJjiZlu+fzxlRvD
	CVT0bmjk6KycSphNDKzvUdFayaDDOjyb9KhGwDg5lW+oNWZBAXlcVjXnI4wqQ5Evjtb0gP6VZ3O
	3+8SWjQRXz/ol0XZi44I5PHaathns/ys3/gg99nINR+EiDRxrsyGkr+GQgZ/IFf7lcFIAK++OJ0
	hzzXIHj+sTol+knLbvsQ=
X-Received: by 2002:a17:903:2286:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f1ba131ac2mr77760555ad.20.1796535154258;
        Sat, 05 Dec 2026 21:32:34 -0800 (PST)
Received: from LDYT9Q2G2M.fudan.edu.cn ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa28sm32811875ad.19.2026.12.05.21.32.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 21:32:33 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 13:32:26 +0800
Message-ID: <20261206025500.37999-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-2-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com> <20261206024833.37825-2-zhiqizhangg@gmail.com>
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

Thanks for the review.

The double put would happen if the older per-codec match allocation
patches were applied on top of this core change, but v3 supersedes those
per-codec patches.  This v3 series is based on current master, where
pm4125, wcd937x and wcd939x do not drop rxnode/txnode after
component_match_add_release() failure.

So the submitted v3 series does not introduce that double of_node_put().
The old per-codec patches should not be applied together with this core
fix.

I agree that documenting the ownership rule would make the contract
clearer: once compare_data is passed with a release callback,
component_match_add_release() owns releasing it even when adding the entry
fails.  I can send a v4 with a kernel-doc clarification if preferred.

Thanks,
Zhiqi
